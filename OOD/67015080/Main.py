import cv2
import numpy as np
import random

screen_height = 400
screen_width = 400

color_snake = (0, 255, 0)
color_food = (0, 0, 255)
color_bg = (0, 0, 0)
color_text = (255, 255, 255)

snake_size = 10
food_size = 10

score = 0
high_score = 0

directions = {
    'UP': (0, -snake_size),
    'DOWN': (0, snake_size),
    'LEFT': (-snake_size, 0),
    'RIGHT': (snake_size, 0)
}

snake_dir = 'RIGHT'

screen = np.zeros((screen_height, screen_width, 3), dtype=np.uint8)

def menu_game():
    global score, snake_pos
    snake_pos = [(100, 100)]
    score = 0
    screen[:] = color_bg

    cv2.putText(screen, "Snake Game", (100, 150), cv2.FONT_HERSHEY_SIMPLEX, 1, color_text, 2)
    cv2.putText(screen, "Press Enter To Start", (80, 200), cv2.FONT_HERSHEY_SIMPLEX, 0.7, color_text, 2)
    cv2.putText(screen, "High Score : " + str(high_score), (110, 240), cv2.FONT_HERSHEY_SIMPLEX, 0.7, color_text, 2)
    cv2.imshow('Snake Game', screen)

    while True:
        key = cv2.waitKey(0)
        if key == 13:  
            break

def show_screen():
    screen[:] = color_bg
    cv2.imshow('Snake Game', screen)

def draw_snake(snake_pos):
    for pos in snake_pos:
        cv2.rectangle(screen, pos, (pos[0] + snake_size, pos[1] + snake_size), color_snake, -1)

def move_snake(snake_pos, snake_dir):
    head_x, head_y = snake_pos[0]
    
    # Calculate new head position
    if snake_dir == 'UP':
        new_head = (head_x, head_y - snake_size)
    elif snake_dir == 'DOWN':
        new_head = (head_x, head_y + snake_size)
    elif snake_dir == 'LEFT':
        new_head = (head_x - snake_size, head_y)
    elif snake_dir == 'RIGHT':
        new_head = (head_x + snake_size, head_y)
    
    new_snake_pos = [new_head] + snake_pos[:-1]  # Move head and remove tail

    new_snake_pos[0] = (new_snake_pos[0][0] % screen_width, new_snake_pos[0][1] % screen_height)
    
    return new_snake_pos

def keyboard_input(key):
    global snake_dir
    if key == ord('w') and snake_dir != 'DOWN':
        snake_dir = 'UP'
    elif key == ord('s') and snake_dir != 'UP':
        snake_dir = 'DOWN'
    elif key == ord('a') and snake_dir != 'RIGHT':
        snake_dir = 'LEFT'
    elif key == ord('d') and snake_dir != 'LEFT':
        snake_dir = 'RIGHT'

def random_food_position():
    x = random.randint(0, (screen_width - food_size) // food_size) * food_size
    y = random.randint(0, (screen_height - food_size) // food_size) * food_size
    return x, y

def eat_food(snake_head, food_pos):
    return snake_head == food_pos

def check_game_over(snake_pos):
    snake_head = snake_pos[0]

    #Check if head crash the snake body
    if len(snake_pos) > 2:
        if snake_head in snake_pos[1:]:
            return True
    #Check X-axis
    if snake_pos[0][0] == 0 or snake_pos[0][0] == 400:
        return True
    #Check Y-axis
    if snake_pos[0][1] == 0 or snake_pos[0][1] == 400:
        return True
    
    return False
    
food_pos = random_food_position()  

menu_game()

while True:
    key = cv2.waitKey(100)
    keyboard_input(key)  

    snake_pos = move_snake(snake_pos, snake_dir)
    screen[:] = color_bg  

    print(snake_pos)

    if eat_food(snake_pos[0], food_pos):
        score += 1
        snake_pos.append(snake_pos[-1])  
        food_pos = random_food_position() 
    
    if check_game_over(snake_pos):
        food_pos = random_food_position() 
        menu_game()

    if high_score < score:
        high_score = score
    
    # print(snake_pos)
    draw_snake(snake_pos)
    cv2.rectangle(screen, food_pos, (food_pos[0] + food_size, food_pos[1] + food_size), color_food, -1)
    cv2.putText(screen, 'Score: ' + str(score), (10, 30), cv2.FONT_HERSHEY_SIMPLEX, 1, color_text, 2)
    
    cv2.imshow('Snake Game', screen)

    if key == 27:
        break

cv2.destroyAllWindows()
