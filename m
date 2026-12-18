Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797601449;
	b=sH29DEk6oca/47ww2ZO7KcZMPYl2qRzbSXBEkoEWLW7c4I64QsdFpTpmD80eVODEpgM2
	 clkmasvtOI/SFIHV7xrZqR4ep9cjvY1cNa7mcubaDW5TfvTCcng5d10LeRi1gpQhlU1NA
	 fulN54FxyvcZckddFsCB+guU19LsEzlFNaIcrOBiE3f6ihn4zERj1El6b/HaIUvnoOeFU
	 qsapvZbdwGtLfcUh5Zk2jMsoBQh/qWZvWGe3kGi7T0pgpS7ud4pLOh6pxoA3g+wULK1KX
	 VwS/k35o1G3KCbCnx+L/wZSgvXIJqSLB1qR2NBQBwHmWWHS50PFGOUQ9af0aj5Nouaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797601449;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
	b=ynw2knWFNt83wAdfF5NhNW0wUU+pT8PBc+sCNYRV6ELKblnLbobDtVeBZjWDNqU4y3wi
	 apvDuPIyhGpuVIdvS9UExXlJ83p8gMoaKOyiVAH/I7xfN84Yr1VF7yq6SDx3gBN78HV7r
	 Nl4v/5hYa+qkUfuvg7b4VRyf66+FWtxYAfS2UO4MzQujjFv9PgdoZqCWLP/72SiimAMmP
	 t1jcjNwG8rSef/HPU0qOpgrMyui7PacvL4fOVUKmJxDxNd/J5/3TbKxi0pAoyEiBlwRKA
	 SnHDClNLytgPX7YrIuCpKIwf1Ad1ji5xGevIc7GpolxMHyDKNJuvHACCoKp4aaVzFPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu6IFoGV;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3982606A32D
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 13:44:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3982606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iu6IFoGV
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bd84544573so15208895e9.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 05:44:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797601447; x=1798206247; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
        b=iu6IFoGVn989Rgey6Wi3FrmvZsjD4IlQSTgaNBWuUWGTQzx5hN0bcUZbYahV2qPPVz
         Pjf89/MuErJi2+hrVp1mYDMPK8mgPmO3KisjJaJ7do/STE2Qh8wnkX4nP8IZcEGSWN5j
         0yNpvea8EwFJUlP2hXegoiJvgULHHcUzpVMYUyhDUGOs4g1aynDpbM7yYfUskZqFPAzY
         LGsbYhtB6dwXOLpvqWewYBu2hERUXB5yqTpj9WbLXzMrKY9WDgHZPGjrwJdjLe1wxt2U
         faM/Rcnulqm5MdVLRRzALj/Nx6do0ZoMY3UBe3TON3KxVkkqi6c3+haJfPc++iGJg2Lw
         weCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797601447; x=1798206247;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0ufHsNlmVATThYmY5M5SoiEIWUNaH3CxHKvPTCB7g5k=;
        b=a8Dp9LqFcN13z7spd3NyuFH3gC1Dbifnd6dlVLkDAMl6tSGdgTX0Wh5K/P0dsf+1ca
         aaB/ShKgz1h40ElhTb3Cz9lNrV6gxlEpSXhJ/wiKndESomN91lQOQwraBabO+O0mdNo3
         4Ck+f0c9MUS5Y+yIAeoORzkrNN+IyIphDFzzt5J+R4xhhcguVYpz2Fd+BEcqtNk1xXw4
         p4LtOEYEXj3X/0NppzbKBqmnvj4M9DOMrxRS0HqharCk7pcXS0uZgHzh6Idu5e5cH53B
         Pu+jCBDAzg4TmvPxhC+3dI0QIYU+tmAYHhW44aansUMVi7+hlmQVbS+2JVnYqILRRp95
         //Qg==
X-Forwarded-Encrypted: i=1; AL+hErGySVBBuXancztADV3JUuYTt8TVJRr0lg4KcncDM6LEJlbcEdkdK6arJU2ENRUhc/gUMQJMiA41obVo4g8=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNY2lyctrc+LsHSt0WEOZ+YQ5KBZ6kX+SlN3LYYrPSSbWPHVLG
	g0s+uaN58WUj3fk7Mg1EIUIjSRay0yfCH5W+d7A4rOee2MY2+V5i2grqk/J9WtGKLh8=
X-Gm-Gg: AZFdTZdgZFRlw9g5lXBK+K9lg0yxzwB6I0GRlfGyavwpPpJBOtM7Zx9y5vIOCXA+Tuv
	ACL2Rx6ijtfdyc+/cAr/YIVGNcu95RRFNI/WMxV7qkbW20Ld/yqGiUq8jRLO0wgY92aChCaSxoM
	W1nDdfWG69MM0cGSefkWjJL8tW4GjFG+8rIefMGSzrqP3UrRCclVzCuXOTWxoSk/bGUUs/mAxsp
	o5+rpfPCsnO4MMIJ3OeAmR5IwyCyW9GND/jDAqWLyySPLhANWCUxfShdJyr1Uak/kZZwLi0BWBm
	iyn/pIAI2i1G3JUsWn07jS1LuoRrWzbLI2ju56v12YED19C8jWtIZdzMcaip9xh84u51xsthYKt
	wwxgn6vkR6y9mI/TRPNSmFFw0Ou1rpLGzleoFWa8/wadvmLyYmNVFbODgwj53O4Jo4DhvogdJt2
	kJMhO4CuR7t3yc/zMYYAf7TROFt/nGC5+GIpmoaOAsk3m+DpwUB6gN7ZXIfg7WiQvPR5Iecw2iv
	SxupMRzyL8wzi94vSpa3PFKZVjnnB154eVYnvJqONIYk1unvWolCFv2YEOAbYwZUjfLzK7X1oZH
	KoG0s0yFUsKol2uJvCH1fkWyUuRcCuc/U3ZZ4NhyiIorIs/h8A==
X-Received: by 2002:a05:600c:a00b:b0:4a2:d99:3171 with SMTP id 5b1f17b1804b1-4bd9e0cc284mr105132985e9.23.1797601447052;
        Fri, 18 Dec 2026 05:44:07 -0800 (PST)
Received: from pop-os.. ([89.28.56.173])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8970ebdesm269790125e9.2.2026.12.18.05.44.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:44:06 -0800 (PST)
From: Albu Victor-Marian <albu.victor.m@gmail.com>
To: gregkh@linuxfoundation.org
Cc: error27@gmail.com,
	christian.gromm@microchip.com,
	parthiban.veerasooran@microchip.com,
	linux-staging@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Albu Victor-Marian <albu.victor.m@gmail.com>
Subject: [PATCH v3] staging: most: dim2: add missing Return: documentation
Date: Fri, 18 Dec 2026 15:43:35 +0200
Message-ID: <20261218134335.316295-1-albu.victor.m@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Add missing Return: descriptions to functions in dim2.c.

Signed-off-by: Albu Victor-Marian <albu.victor.m@gmail.com>
Reviewed-by: Dan Carpenter <error27@gmail.com>
---
Changes in v3:
- Add Reviewed-by tag from Dan Carpenter.
- Rebase onto latest staging tree.

Changes in v2:
- Simplified the Return: descriptions.

 drivers/staging/most/dim2/dim2.c | 24 ++++++++++++++++++++----
 1 file changed, 20 insertions(+), 4 deletions(-)

diff --git a/drivers/staging/most/dim2/dim2.c b/drivers/staging/most/dim2/dim2.c
index 0e2512d1663..34c0eb796c2 100644
--- a/drivers/staging/most/dim2/dim2.c
+++ b/drivers/staging/most/dim2/dim2.c
@@ -156,6 +156,8 @@ void dimcb_on_error(u8 error_id, const char *error_message)
  * @hdm_ch: channel specific data
  *
  * Transfer a buffer from pending_list if the channel is ready
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int try_start_dim_transfer(struct hdm_channel *hdm_ch)
 {
@@ -211,6 +213,8 @@ static int try_start_dim_transfer(struct hdm_channel *hdm_ch)
  * @data: private data
  *
  * Wait for network status and deliver it to mostcore once it is received
+ *
+ * Return: 0 when the thread stops without error.
  */
 static int deliver_netinfo_thread(void *data)
 {
@@ -392,6 +396,9 @@ static irqreturn_t dim2_task_irq(int irq, void *_dev)
  *
  * Acknowledge the interrupt and service each initialized channel,
  * if needed, in task context.
+ *
+ * Return: IRQ_WAKE_THREAD after acknowledging the interrupt and
+ * servicing each initialized channel.
  */
 static irqreturn_t dim2_ahb_isr(int irq, void *_dev)
 {
@@ -442,7 +449,9 @@ static void complete_all_mbos(struct list_head *head)
  * @ccfg: structure that holds the configuration information
  *
  * Receives configuration information from mostcore and initialize
- * the corresponding channel. Return 0 on success, negative on failure.
+ * the corresponding channel.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int configure_channel(struct most_interface *most_iface, int ch_idx,
                             struct most_channel_config *ccfg)
@@ -561,7 +570,9 @@ static int configure_channel(struct most_interface *most_iface, int ch_idx,
  * @mbo: pointer to the buffer object
  *
  * Push the buffer into pending_list and try to transfer one buffer from
- * pending_list. Return 0 on success, negative on failure.
+ * pending_list.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int enqueue(struct most_interface *most_iface, int ch_idx,
                   struct mbo *mbo)
@@ -637,7 +648,9 @@ static void request_netinfo(struct most_interface *most_iface, int ch_idx,
  * @ch_idx: corresponding channel ID
  *
  * Destroy a channel and complete all the buffers in both started_list &
- * pending_list. Return 0 on success, negative on failure.
+ * pending_list.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int poison_channel(struct most_interface *most_iface, int ch_idx)
 {
@@ -710,6 +723,8 @@ static struct {
  *
  * By success stores one of the CLK_{NUMBER}FS in the *val and returns 0,
  * otherwise returns -EINVAL.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int get_dim2_clk_speed(const char *clock_speed, u8 *val)
 {
@@ -746,7 +761,8 @@ static void dim2_release(struct device *d)
  * @pdev: platform device structure
  *
  * Register the dim2 interface with mostcore and initialize it.
- * Return 0 on success, negative on failure.
+ *
+ * Return: 0 on success, negative on failure.
  */
 static int dim2_probe(struct platform_device *pdev)
 {
--
2.54.0

