Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797883633;
	b=U8vWuQ/L8wSnpakk5HT7E9MdxB/EbP5UvdAV+BtZO4FMbi8naVkmaePSgP2DpKimQn+U
	 nBgLN96U801psOMonrnEF3vGVuDc//xu8FwRYWwKCRX2rJx8hRPYAsiMdxJ90nkTN9ZZD
	 dxgBuRTjRXtJ7awH6xedgbr9XDssVS4Y24Q+GTxtLA8O4i5fYY/lAOZImNSQdCar1zzhZ
	 YeOX9gOvHfSXI2zctseD+3SfZsbpVQhkIF7WLSg8OsEMeQZqgFvZ8AZyQdFVUOC9MKKts
	 mZrpXREt+LKdfoncJwyRKBUS2UBqJW0LbPf+4Rw9uL72PPiR0d3J25XIMAiUuobNf4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797883633;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0igWyLO4yNG2oMRxYlbB/tJ/ZDZYMSAY+UaxJEuUdzw=;
	b=m+5qbRZtECingDBV9g+qg4Ez1uSoMhUl3/j7Q9KEaQox5KYn6l32/uN7as+FA35B+ZZJ
	 7TDrgOCvU69DveueJF8YFStKgblqQnBikjlqnatO+W0IRZW+85miCTEftAKcVUGJzLrMV
	 RXs8IqYLbXi00+iM30QGB+dkeL4KsvXzclzb6neB1WVS8a95mlWHSKyPu7C0NYxsqT2kv
	 9RnyQiGpnzkeWOtPt6k7Ddwo8yvjyCTXNRiQoSkuQdhUwx4O9qxn7+TYZY72t5flgL/F9
	 XZ19UDqqa3Uix5TEYNGywY3m5kNkLZq4Dp+0MzTaixbhLQiUpccv3mpCKbqWw/nXypw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjGKZ5Sf;
	arc=none smtp.remote-ip=209.85.128.45
Received: from mail-wm1-f45.google.com (mail-wm1-f45.google.com [209.85.128.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B68D4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 20:07:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B68D4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gjGKZ5Sf
Received: by mail-wm1-f45.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so691205e9.2
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 12:07:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797883631; x=1798488431; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0igWyLO4yNG2oMRxYlbB/tJ/ZDZYMSAY+UaxJEuUdzw=;
        b=gjGKZ5SfWIpxa1x7jKciz6YYL3AIxG8e2F4T289m87GAs0QLkAlTAp3H0AKAiDROaW
         eDbJ98ohT/U4aK7YgOmjPAcRRBiE/GoUz0ua4Wv8H4icQ1zc2JPEwLNfU1uWHNlH+sPg
         jzikQvo90mrVjqWNNi2r7afXcPNQs/MvHc8KdhctGerFyW7OTmnTwM1xU2gtI8KkbP2k
         C6jfuijEUxrvC2H2ZngJNPaBSGYc58lC31Z0lxRxI4Fw9fZEtE5VCKqO+Zcs6wQDu40c
         Zy+RzpmlHemri8ghSYVqsfXdpMz3syCbjHba8qd6w6Itl3N9OIGiuylKLSAXWpvmjS7W
         dJDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797883631; x=1798488431;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0igWyLO4yNG2oMRxYlbB/tJ/ZDZYMSAY+UaxJEuUdzw=;
        b=Z9eDgKlAprPo1ZfTHRgMUgUq/n9tq8q3dBM/eIY16s7Df+q6r8YqWJo0OuoMdXDZ+r
         nBSgSEZfyqdVwNPgKuoRSX7rd5iHT0QHRcnSnlOiI9Q0Wiy3pAHwqtZInUHvNlvtxHEC
         ynBiwWTqG44Wei36wh/UyjNUaVzLs6Z8VrMgZs7d/g4kzJ+53/Bnjf6KCehiaJEL4de+
         wOEhcmDLdBNsiYjVkSl7hOmLWl6vwiMyoNbS37GGzmyjpbVOhh3tRNqcE1g6cg1E7uM/
         0SHFXhIC5I6qQ97VRUOfLtLoQKA+ajVBNVn2vf0zNGFK+l7JpP48j1r60OTNQdkpXDAX
         CdWQ==
X-Forwarded-Encrypted: i=1; AL+hErEx0rbsiq5xnE6atyb/nVx6t3YB6LTvj15Xw5xZUw/ZbIZiFcCfRbRySgg2MiMoKiT2Jss3H5wSei/jNd4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFs/gR1RbxzIc8mU34jF7LA2dfJuIjKQ5uo4IUeVNfCFlI9fXK9
	fOdlzawBrLv2uMbgBWGVxRsSZX9x+1PH2AEl6ILPpic1ZR9C4mkSvr4R
X-Gm-Gg: AZFdTZc57O/nHC5nHCmTPgP8+wvmwXfHVTgNp8SK+UaG60MzMJjmeWx3t/VjIwx/hie
	Ba8b+2azCndoBdKArcrFSljOMz9YiOrNUeiby2ram9bLK0muuBNyj1pi9hu99LxJzHNoMPZt61m
	LZVSLejb2qrRm3oK0RLBogbHbsoTxN8uQNFP64zPG1VPdXktjiZeDSuTpIty7V9CHuR+QMXC8kg
	SSru0EGUNANgzxlhW9Jay6mHaDDghglr7QbiPwqj6WUNyz6mdwvdplSbC8MPbt+r0BxqC2PcV5o
	FJYMbsViw4qeWppLpIJEu6L5VmjLWUm5zalEufj0Lx4iVDeU4QooclsxRP9zvnYlzUsUpFmQjI6
	83FN0vjHqCP7Ohgqy4r48RKbm+XL4vX7BcyPlkNNYJMZ3/rJAoNZXXJ+UGH4VqLJIV8q+XEpeIt
	kcyxi8S/a8TkNxAlQcTd1xD8DCOtLoHIad1zsWZXOLp7Gp1zKv5k7Ma6v4cJTaYuutz2iHOC7S/
	urcy04wVgQuR2xOe5rZphV/+nuGAipM2z085rldicUAZrIbTuhVe4OKNFsOLG1DMinwJmeRpww8
	vy/rC4H0aMGtGDsfCTgUmbXzJvMjm/XhF8aHwoslfvTWPX20e/PjeQ==
X-Received: by 2002:a05:600c:524a:b0:4bd:cdfe:375f with SMTP id 5b1f17b1804b1-4bdcdfe3777mr10001865e9.21.1797883630808;
        Mon, 21 Dec 2026 12:07:10 -0800 (PST)
Received: from talel-gentoo ([41.227.105.74])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f96d9sm304521245e9.8.2026.12.21.12.07.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 12:07:10 -0800 (PST)
From: Talel Zighni <talelzigni24@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: Julian Braha <julianbraha@gmail.com>,
	linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Talel Zighni <talelzigni24@gmail.com>
Subject: [PATCH v3] kconfig: menuconfig: add search history
Date: Mon, 21 Dec 2026 21:06:55 +0100
Message-ID: <20261221200655.339153-1-talelzigni24@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Add the ability to navigate query (/) history in menuconfig.
Keep a small static history of 32 entries, allowing the use of Up
and Down arrow keys in the search prompt to cycle through previous
searches while preserving any partially typed input. TAB continues
to navigate to the Ok and Help buttons.
Empty and duplicate searched are not added

Signed-off-by: Talel Zighni <talelzigni24@gmail.com>
---
changes in v3:
- Move a duplicate search to the most recent position instead of
  adding it again.

 scripts/kconfig/lxdialog/dialog.h   |  9 ++++
 scripts/kconfig/lxdialog/inputbox.c | 82 +++++++++++++++++++++++++++--
 scripts/kconfig/mconf.c             | 37 +++++++++++--
 3 files changed, 122 insertions(+), 6 deletions(-)

diff --git a/scripts/kconfig/lxdialog/dialog.h b/scripts/kconfig/lxdialog/dialog.h
index f6c2ebe6d..f71a012ff 100644
--- a/scripts/kconfig/lxdialog/dialog.h
+++ b/scripts/kconfig/lxdialog/dialog.h
@@ -24,6 +24,7 @@
 #define TAB 9
 #define MAX_LEN 2048
 #define BUF_SIZE (10*1024)
+#define INPUT_HISTORY_MAX 32
 #define MIN(x,y) (x < y ? x : y)
 #define MAX(x,y) (x > y ? x : y)
 
@@ -143,6 +144,11 @@ struct dialog_list {
 	struct dialog_list *next;
 };
 
+struct input_history {
+	char *entries[INPUT_HISTORY_MAX];
+	int len; /* the number of used entries */
+};
+
 extern struct dialog_list *item_cur;
 extern struct dialog_list item_nil;
 extern struct dialog_list *item_head;
@@ -201,3 +207,6 @@ int dialog_checklist(const char *title, const char *prompt, int height,
 		     int width, int list_height);
 int dialog_inputbox(const char *title, const char *prompt, int height,
 		    int width, const char *init);
+int dialog_inputbox_hist(const char *title, const char *prompt, int height,
+			 int width, const char *init,
+			 const struct input_history *history);
diff --git a/scripts/kconfig/lxdialog/inputbox.c b/scripts/kconfig/lxdialog/inputbox.c
index 5e4a13172..e05b16bef 100644
--- a/scripts/kconfig/lxdialog/inputbox.c
+++ b/scripts/kconfig/lxdialog/inputbox.c
@@ -25,15 +25,54 @@ static void print_buttons(WINDOW * dialog, int height, int width, int selected)
 	wrefresh(dialog);
 }
 
+static void inputbox_set_text(WINDOW *dialog, int box_y, int box_x,
+			      int box_width, char *instr, const char *text,
+			      int *len, int *pos, int *show_x, int *input_x)
+{
+	int i;
+
+	snprintf(instr, MAX_LEN + 1, "%s", text ? text : "");
+	*len = strlen(instr);
+	*pos = *len;
+
+	if (*len >= box_width) {
+		*show_x = *len - box_width + 1;
+		*input_x = box_width - 1;
+	} else {
+		*show_x = 0;
+		*input_x = *len;
+	}
+
+	wattrset(dialog, dlg.inputbox.atr);
+	wmove(dialog, box_y, box_x);
+	for (i = 0; i < box_width; i++) {
+		if (i < *len - *show_x)
+			waddch(dialog, instr[*show_x + i]);
+		else
+			waddch(dialog, ' ');
+	}
+	wmove(dialog, box_y, box_x + *input_x);
+	wrefresh(dialog);
+}
+
+int dialog_inputbox(const char *title, const char *prompt, int height, int width,
+		    const char *init)
+{
+	return dialog_inputbox_hist(title, prompt, height, width, init, NULL);
+}
+
 /*
  * Display a dialog box for inputing a string
  */
-int dialog_inputbox(const char *title, const char *prompt, int height, int width,
-		    const char *init)
+int dialog_inputbox_hist(const char *title, const char *prompt, int height,
+			 int width, const char *init,
+			 const struct input_history *history)
 {
 	int i, x, y, box_y, box_x, box_width;
 	int input_x = 0, key = 0, button = -1;
 	int show_x, len, pos;
+	int hist_idx = history ? history->len : 0;
+	char saved_input[MAX_LEN + 1] = "";
 	char *instr = dialog_input_result;
 	WINDOW *dialog;
 
@@ -110,9 +149,46 @@ int dialog_inputbox(const char *title, const char *prompt, int height, int width
 
 		if (button == -1) {	/* Input box selected */
 			switch (key) {
-			case TAB:
 			case KEY_UP:
+				if (!history)
+					break;
+				if (!history->len)
+					continue;
+				if (hist_idx == history->len)
+					snprintf(saved_input,
+						 sizeof(saved_input), "%s",
+						 instr);
+				if (hist_idx > 0) {
+					hist_idx--;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  history->entries[hist_idx],
+							  &len, &pos, &show_x,
+							  &input_x);
+				}
+				continue;
 			case KEY_DOWN:
+				if (!history)
+					break;
+				if (!history->len)
+					continue;
+				if (hist_idx < history->len - 1) {
+					hist_idx++;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  history->entries[hist_idx],
+							  &len, &pos, &show_x,
+							  &input_x);
+				} else if (hist_idx == history->len - 1) {
+					hist_idx = history->len;
+					inputbox_set_text(dialog, box_y, box_x,
+							  box_width, instr,
+							  saved_input,
+							  &len, &pos, &show_x,
+							  &input_x);
+				}
+				continue;
+			case TAB:
 				break;
 			case KEY_BACKSPACE:
 			case 8:   /* ^H */
diff --git a/scripts/kconfig/mconf.c b/scripts/kconfig/mconf.c
index b8b7bba84..66b9efb38 100644
--- a/scripts/kconfig/mconf.c
+++ b/scripts/kconfig/mconf.c
@@ -310,6 +310,7 @@ struct subtitle_part {
 	const char *text;
 };
 static LIST_HEAD(trail);
+static struct input_history hist;
 
 static struct subtitle_list *subtitles;
 static void set_subtitle(void)
@@ -381,6 +382,34 @@ static void show_help(struct menu *menu)
 	str_free(&help);
 }
 
+static void search_history_add(struct input_history *h, const char *str)
+{
+	int i;
+
+	if (!str || !*str)
+		return;
+
+	for (i = 0; i < h->len; i++) {
+		char *e = h->entries[i];
+
+		if (strcmp(str, h->entries[i]) != 0)
+			continue;
+
+		memmove(&h->entries[i], &h->entries[i + 1],
+			(h->len - i - 1) * sizeof(h->entries[0]));
+		h->entries[h->len - 1] = e;
+		return;
+	}
+	if (h->len == INPUT_HISTORY_MAX) {
+		free(h->entries[0]);
+		memmove(&h->entries[0], &h->entries[1],
+			(INPUT_HISTORY_MAX - 1) * sizeof(h->entries[0]));
+		h->len--;
+	}
+
+	h->entries[h->len++] = xstrdup(str);
+}
+
 static void search_conf(void)
 {
 	struct symbol **sym_arr;
@@ -398,9 +427,9 @@ static void search_conf(void)
 
 again:
 	dialog_clear();
-	dres = dialog_inputbox("Search Configuration Parameter",
-			      str_get(&title),
-			      10, 75, "");
+	dres = dialog_inputbox_hist("Search Configuration Parameter",
+				    str_get(&title),
+				    10, 75, "", &hist);
 	switch (dres) {
 	case 0:
 		break;
@@ -412,6 +441,8 @@ static void search_conf(void)
 		return;
 	}
 
+	search_history_add(&hist, dialog_input_result);
+
 	/* strip the prefix if necessary */
 	dialog_input = dialog_input_result;
 	if (strncasecmp(dialog_input_result, CONFIG_, strlen(CONFIG_)) == 0)
-- 
2.98.0

