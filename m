Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798096179;
	b=HkaS+XDXrnMeiOTAPGmksxFkt6l+d6vrUuiiIE9klm3s8pzOco+GvUH5zGh0h3QjBZGh
	 XAKw8x0SQXs1dDPEmGlOGbJebOvcDBDueIT6pH90bd0T4GInxHV9jM5vaCDK0+CkiI0Le
	 8FRFrV6r1rrzZ8+xpOebjvDYOaIokXyImAFJgNrn+DlTGGHWcB+ld27Ws/Gpkkm844koQ
	 YLds61/RsJxVMyhnuouKfVGZiFknarN3UJ5htOxUb6p30S7g9vba9qjt0xG36A+a/73XB
	 fauaqZVPmKbZ+L/6k+GdtNnMKlZDNKJOCXaozmizfS++3LxFcyxiVIHotumMywp/TfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798096179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
	b=dxQImGPwPEkzoA65liDJC9ekBxby0lZBB5/z71g+lbqd/NqVRJTiSUdNgeN4yzVpdoR9
	 Lr9QY1qXDLnyzzzDXaK0jIDeyciwkajegG7GHOlulMMPpgpV/zpQ+CQHIx9iiKQKD3XP6
	 vlBchjHWOlBXQCXq4BRjnP8s1pp96MAV58W/RzECILeBr6O6OS9jc1Bh1HLKf/qGqtspP
	 REuKC5tl3LtBO/2saQuCQyuuEHvbMicOCen3/O+6eegJ2yhUL/UE+xqlmc6vLlm2RwrYi
	 566gFYkXMbKu5CVBQUDRdva4cpNGLA1UhyJhPie2GqhuB4QZj2yZUSnfNZ3kvQoiEzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xq/YQeYz";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4165A606A322
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 07:09:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4165A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xq/YQeYz
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f775b08c86so15915895ad.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 23:09:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798096178; x=1798700978; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
        b=xq/YQeYznv+dF8b3SyC6SvN1M6uV66YIYbcP2H86cClBC5+AhqKoLgaG40A0I5NPlF
         KCRYjNAITfbgV2dgQuAAvzPzLz/DHC6+BlyFXH20UlgktVj4tMEXTGWragXG5fP3nlLG
         BkrikSSuou76wZTrjnX7UEQhMWwSOWs1wK7sWNO4lDwOnEeaw3UnhNQAZMyCBc/U8cU4
         hx++enVaKxYEhZHqt1tiQjX+GK0TqkqwTrCb30HyD3X+plmdfQw1Lv6S4REsqKJDGWkK
         gS76Fyk0W+0D2ToJdfgExr/R1CVvsCYqsIFCw/CqtsJQXyQoujs770pubPyxwj7re1ig
         qLTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798096178; x=1798700978;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7exD5od8LDeOy5Rvi9n/24vlN4BIp7YvlpxEvQ0Rxz8=;
        b=Kuw+JJzisBjD65GD1T4KNalbYxz/7LyuduhRrxjkRqIeIj3eVM8GhepUxNrEM8yRTQ
         gFYyl/kB8JCXvd6fb/J0R4LCH8K7xB0TVnjDISNmpY3p4zgX75zi83MgsnvV43zmUKHc
         /DRVs8NWdFLAIYAkPZCuQGJJj7m5UuUFvpVV9w9os9fat3Y1ZyVA/I11Eb7nqrSxze+/
         dhl5C8k3ViP83njZfO8iWOVAJCzYBiup5QkITnymJRtj8+48C5HGyV5nhRnc4PkK3F8n
         CGhwbWMtgn4Jd5DZdRXf+44M+SDEdR4tuEZBk8oFqihsuA5CO/XXLgINy9hYAStgufiy
         EH1g==
X-Forwarded-Encrypted: i=1; AL+hErHUdAfS+C8x/1Tih9jWoHGeq9B+7WsUBa1ZLj5p/79Q8a1/PI4rvED4hmUDAXOHifQYMoqTktrHNbEG2ic=@vger.kernel.org
X-Gm-Message-State: AB4q+uExYYwA9asg1TsCP31x05MiP9KKTR85cvnV/8N+tRg/Et02mfmd
	kKftGaj2N3Qe8BsW2OdrVZDpcqHMRJNsir206+b7njahKk2mq4Cgibob
X-Gm-Gg: AZFdTZeJOn2klfm22PcdQ8P6cC4MLyCMbicul41mn5ZYRsklnfGMad2EzW8VAAhYktl
	94bL5E0mo5JBM6LBdsXn6RguUFc9m2qt+rhtlAPsNdeVL+nTBXTJqbMhnt6RN/+nrKlaIqSLpzl
	8/vwwWigHUZHB49W+7o65awwPGqWQZ95NR9NaHogf3kfTYcWW0Ib2NMYpR5dHasTDfOGG/OwWyG
	lKnx94ZeFPXBUWSaoBtyqe+8BJ8SKAbhFSMS87bHEZOMKKYyb/gLl4N54pMwrCPcIo4TtHWdb3c
	SklRjkfUapWtruoVijzP95miz3Gu7hoBlnLkFdSdd2m5dBuw0byB8ZNrBpPmyNRsGYpqzLlgtwa
	zNsyZkbLw2BL3MWzs5tq/GHf0MSiEg9+QpHVBckVUrexRnCKzwxf1qaWrWgmJChGE/UADFhFmnd
	PeKBmiMYDmqLbVBU3I5sEsSQCt05u/DOOmhaLKciNkQ3Cwrjgl6SfDbPIHqJgiTwhnaA2W5+/y1
	q5agF23m2rD/xxWT/akIkQ7OG+aRb+Z3Vip88gogZ6I/Ur04rBhYQcOOwFX94GpHSeaFbUSd3gF
	CfN9QuKDQ5gpi3jcVO2Vk5tLdTbF5eevtJdKe/pQzc9C6uFs5Cn8AkE8RXcDjwOYmmE0zrd0NSQ
	iCVuQxuJtmY45
X-Received: by 2002:a17:903:2284:b0:2f7:3736:6c7b with SMTP id d9443c01a7336-2f772110c91mr66803755ad.7.1798096178474;
        Wed, 23 Dec 2026 23:09:38 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246253116sm12520087b3a.25.2026.12.23.23.09.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 23:09:38 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Parthiban Veerasooran <parthiban.veerasooran@microchip.com>,
	Christian Gromm <christian.gromm@microchip.com>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-kernel@vger.kernel.org,
	Danish Khateeb <danishkhateeb03@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 3/3] most: configfs: fix use-after-free of links to a removed device
Date: Thu, 24 Dec 2026 12:39:22 +0530
Message-ID: <20261224070922.153945-4-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261224070922.153945-1-danishkhateeb03@gmail.com>
References: <20261224070922.153945-1-danishkhateeb03@gmail.com>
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

mdev_link_release() only takes the link off mdev_link_list if
most_remove_link() succeeds. That fails when the device is gone, so
removing the configfs directory of a link after unplugging its device
frees the link while it is still on the list. The next device to be
registered walks over it:

  BUG: KASAN: slab-use-after-free in strcmp+0x16/0x40
  Read of size 1 at addr ffff888006bb115c by task insmod/78
   strcmp+0x16/0x40
   most_interface_register_notify+0x37/0x90 [most_core]
   most_register_interface+0x650/0x6c0 [most_core]
  Allocated by task 75:
   most_common_make_item+0x48/0x120 [most_core]
   configfs_mkdir+0x24f/0x440

The opposite happens for a link that was never created. It is not on
the list, but if another link to the same channel is, most_remove_link()
succeeds, disconnects that other link, and list_del() is called on an
entry that was never added.

Initialize the list head of each link, so that list_empty() tells
whether the link is on the list. Only disconnect it if it is, and always
take it off the list before freeing it.

Fixes: f9e6b51a998d ("staging: next: configfs: fix release link")
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    Tested in the same way as patch 1, with CONFIG_DEBUG_LIST=y.
    
    Without this patch, removing the directory of a link after its device is
    gone hits the report above when the next device is registered. Removing
    the directory of a link that was never created makes the device node of
    another link to the same channel disappear, and warns about list_del
    corruption. With it, both are clean and the other link keeps working.
    
    An LLM was used to help with this patch.

 drivers/most/configfs.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/most/configfs.c b/drivers/most/configfs.c
index 8f5158d95bc3..fada61e9cf81 100644
--- a/drivers/most/configfs.c
+++ b/drivers/most/configfs.c
@@ -149,8 +149,7 @@ static ssize_t mdev_link_destroy_link_store(struct config_item *item,
 			       mdev_link->comp);
 	if (ret)
 		return ret;
-	if (!list_empty(&mdev_link_list))
-		list_del(&mdev_link->list);
+	list_del_init(&mdev_link->list);
 
 	mdev_link->destroy_link = tmp;
 
@@ -380,23 +379,18 @@ static struct configfs_attribute *mdev_link_attrs[] = {
 static void mdev_link_release(struct config_item *item)
 {
 	struct mdev_link *mdev_link = to_mdev_link(item);
-	int ret;
-
-	if (mdev_link->destroy_link)
-		goto free_item;
 
-	ret = most_remove_link(mdev_link->device, mdev_link->channel,
-			       mdev_link->comp);
-	if (ret) {
+	/*
+	 * Only links on the list are connected. Take them off it even if this
+	 * fails, which it does when the device is gone.
+	 */
+	if (!list_empty(&mdev_link->list) &&
+	    most_remove_link(mdev_link->device, mdev_link->channel,
+			     mdev_link->comp))
 		pr_err("Removing link failed.\n");
-		goto free_item;
-	}
-
-	if (!list_empty(&mdev_link_list))
-		list_del(&mdev_link->list);
 
-free_item:
-	kfree(to_mdev_link(item));
+	list_del_init(&mdev_link->list);
+	kfree(mdev_link);
 }
 
 static struct configfs_item_operations mdev_link_item_ops = {
@@ -434,6 +428,7 @@ static struct config_item *most_common_make_item(struct config_group *group,
 		kfree(mdev_link);
 		return ERR_PTR(-ENOLCK);
 	}
+	INIT_LIST_HEAD(&mdev_link->list);
 	config_item_init_type_name(&mdev_link->item, name,
 				   &mdev_link_type);
 
@@ -530,6 +525,7 @@ static struct config_item *most_snd_grp_make_item(struct config_group *group,
 	if (!mdev_link)
 		return ERR_PTR(-ENOMEM);
 
+	INIT_LIST_HEAD(&mdev_link->list);
 	config_item_init_type_name(&mdev_link->item, name, &mdev_link_type);
 	mdev_link->create_link = false;
 	strcpy(mdev_link->name, name);
-- 
2.98.0

