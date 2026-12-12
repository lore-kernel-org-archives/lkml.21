Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797074478;
	b=OvxXNjx+/aXf3f2kWtG2jcV2D51UkYVPmlVrL8ebkG/opOC2pgn8LIbX4xuEbz3lKOya
	 S+0NrXfEAkejai7IfCiJ/Hbhufugo0wlH5ueJ6aQlSTMJP8YTJUJGvg7cOxmZSMUk+y4C
	 8W4NQBVqW0WTeuS2CxFXGLpRhVth3h7XoaCpXbjYCYdoGfkjAsK53BMPELNtZnC9cv9ks
	 w/vzGEb8bvv1hh6qZpjhtqXBazUkDsfqx1PsOu52fy3uPkLrEkWzGcWWaWtOdDs4U9vCu
	 VnujiHViy288jykTmahlg16bjDEuTOPrzMxehV39PUU5bb7FL4sazLM423KVBkYxOpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797074478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
	b=ndQkYFLWbJzyo5lsPpupX6p3V9Wa6R/HRvE1vCtH26hNY8cSJr9jom0jV/d5iIYZR26T
	 oJii0KEnDuNY/l3Zou2Mc0jgMn6tvEd5xT7PFXS2q1BXE5otKJ0Y5+8IzpDTfPW7tHzYX
	 9Zm0caIvUH4NTLw5SyDP7LqVTRZCSBYnH1oOth3jUtA8qZArbPpPDzLix/y7Leq54I2aP
	 QqjvwkP1Fl0bu0sZKc2rD2+4UpEyH8o5UUNqs3/0RGEd1w2wB8utfqWnuQGzL+s4+KcPV
	 TMfLuTN9WjPC+0Q2OPKbdsQgYwX+8ZiYbUpY469coizU3gk0YbdWEZB/s0FDTdZbsnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Gi4/hje6";
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5A3606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 11:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5A3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gi4/hje6
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-387486ad5abso3269494eec.0
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 03:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797074477; x=1797679277; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
        b=Gi4/hje6RRc5o4AlmtQG2Y7ZJ1tidFY2CKDpGWu16tLaC8DYyNhA7+MtILmNIvVtHZ
         tINd7TDeL0hN0NYsxbjPlsCqV3z/AAqQNeor7sj7IdIJ1/u7C9FREkXQcGAcPcxLoMs2
         PA3slvbjMuF0pxMZ7mDHQbDCdTOQ3NU8Sd4KcJhN3l1nl72NgvJoaLPNlq1Zd5zslK5+
         kmNyuKzEOu+P8q5pDvDJeI55fiF4lG8mvFcG+Bslha9wMHslPf0bOzkHXVL0r7vlIz4B
         3MdLSEwIZFeLrIfrLGoe7xMWAzU4iqhEjgnYXlA1IHiksQtxbsM4AN/alxsk47rIuEok
         Uu2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797074477; x=1797679277;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=djkj/XxoSGAJUI3INmmzCdrGE3yQO+x//y4yVuoRTRQ=;
        b=QTxz3fAmq+mrZtmnGnEuzmPQ+/vF48U/1KTfeASvjc0zvBu3Yv5rtvgTSXjtr/B25Q
         PcLIaiTdoXuMMQMmmFjFNPVIjsoinv6w1ajSbSOrJgVsYpQ6gSX12xtM5qPsFwpXpRbO
         kr/w0TiEXyxKGHHjV8sXrjC+fEZ1BV9xC+B5mdHKcppE48rFazY0fHWU2NHXHlHtaUSI
         aa0mXz1bkw583ex654lMFmKsFrIRraVu4z9lb9me0imU3ZMbFUqVMuM181xciSYIht7I
         CkYk4bptfs2+N7ztFWIeh6JbkoElSLLJdWAnnyNmyVuY4T23Lo4zdz8j8IWdiZesiV1k
         4ALg==
X-Forwarded-Encrypted: i=1; AL+hErFZal/XdatFOk0Xk4JiMtnZXQWf7lgOCzPuzfGt6k+XbqQo+dFuuxOb/2SgupKXWMiQ4CcAgiU5aB3Q5kE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBNmRAsuUrziymSuvnbdCK5xBjq15/QUCBkO/RfQp9v4SDpKMX
	bR5HJcVF4TKu8wF3KG3IaZg0k+HKnBVOnP9q5gkQw4arP1JDI45/jQpa
X-Gm-Gg: AZFdTZdSxoCB2KQpqqC4O7TYAbO8eIUd9VWKTUTYOxmx/TbUm243ALvZyGCXVv95TqC
	dCYJtRhsZhLFcXi8yQQBS9fxrCyCZXVCh5XWyLdxBCmGEvDBX3ybvLF3D+C4pJgZkPXCXwS7GNm
	+oUATo+XEvrSZ8ZIcusFRVIMfDTPNl8KdLXlHRyo7WAXNix4A8IeU2r/motYf3bUZ6N7w5tuXN7
	wJxTpkjkVqHECEXki6T28za6M+/mw96x5YbCb8pHIqCBuZ9r9nsb/rjw+JadYTH1SpeuHYT31ar
	efkVmo9diwb6zVkFpfNc3LSwFpEZN30KsGOXGrEc3z+XXVfN+npgHEqHeEskBzvTzz1k7bca70j
	uvJPWP0nvacZKn6RCo47LNSjpOL0riN4GjsHrvYO1NeMoHJNkG+eta4vWK3HR0StbmkHuvo9BSm
	I8H3Qbtttj5PWv9fyF7NY/pDvBHjDifB1B2eH4TN/ml0vYoqeRMacfRX2WHQDOfJjZc4QoLleUZ
	FvYtUfnbdKRVKF7qPjj+jrxYwjzNdsUwshPbsKpZ2Iyww62XlSM36HAE2DeCIxdLoh+KBFd8oLP
	9y+lH0K6P4QAlvpxqhv98b96WL1g3mmIVU5rHPb1URT48nLJKPOHeO6DFSVu
X-Received: by 2002:a05:7300:6ca6:b0:386:e571:4bb4 with SMTP id 5a478bee46e88-389f6394ac6mr1704736eec.13.1797074476835;
        Sat, 12 Dec 2026 03:21:16 -0800 (PST)
Received: from [192.168.0.108] ([179.218.228.110])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f758f6a2sm6098077eec.9.2026.12.12.03.21.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 03:21:16 -0800 (PST)
From: Fabricio Akio <fabricioakio@gmail.com>
Date: Sat, 12 Dec 2026 08:21:05 -0300
Subject: [PATCH v4 1/2] usb: gadget: u_serial: Publish the console only
 under port_lock
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-u-serial-console-dequeue-v4-1-c338d10433ad@gmail.com>
References: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
In-Reply-To: <20261212-u-serial-console-dequeue-v4-0-c338d10433ad@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Neill Kapron <nkapron@google.com>
Cc: Krystian Kaniewski <krystianmkaniewski@gmail.com>, 
 Brian Ellis <brianellis@gotenna.com>, Ai Chao <aichao@kylinos.cn>, 
 Mehmet Fide <mehmet.fide@screeningeagle.com>, 
 =?utf-8?q?Micha=C5=82_Miros=C5=82aw?= <mirq-linux@rere.qmqm.pl>, 
 Prashanth K <prashanth.k@oss.qualcomm.com>, linux-usb@vger.kernel.org, 
 linux-kernel@vger.kernel.org, Fabricio Akio <fabricioakio@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797074469; l=1827;
 i=fabricioakio@gmail.com; s=20260928; h=from:subject:message-id;
 bh=L/bkvurGDDpjGfaxGUaFF551ftLRTSgZevGK8JNB1jM=;
 b=eMageArn7S0dxtaYYbBiDM1LzHjzW00x+TmPcMCxq7CrmNryupbNHQ/NJ1M7TLWsAyYd0snE4
 wv95BrWFbqvBQKsU9IRQ8nOjpx9hzAgesLAz3jlD+S5070qocEQgDpA
X-Developer-Key: i=fabricioakio@gmail.com; a=ed25519;
 pk=TlMUT8bPI/ZQzp2q24BIQTb2qSx/jdUTBlGEXIRCm54=

gserial_connect() and gserial_disconnect() find the console through
port->console under port_lock, but gs_console_init() sets it before
taking the lock, and gs_console_exit() clears it after dropping it.
A host connect while the console is being turned on through configfs
can then connect it twice, leaking the first request. While it is
being turned off, a connect can attach a request to the console being
freed and schedule its work after cancel_work_sync().

Set and clear port->console under port_lock, together with connecting
and disconnecting the console.

Fixes: d7cb8fb7aa7d ("usb: gadget: u_serial: allow more console gadget ports")
Cc: stable@vger.kernel.org
Signed-off-by: Fabricio Akio <fabricioakio@gmail.com>
---
 drivers/usb/gadget/function/u_serial.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/gadget/function/u_serial.c b/drivers/usb/gadget/function/u_serial.c
index ff912c29d6be..3f85dfb43e43 100644
--- a/drivers/usb/gadget/function/u_serial.c
+++ b/drivers/usb/gadget/function/u_serial.c
@@ -1187,10 +1187,10 @@ static int gs_console_init(struct gs_port *port)
 		return err;
 	}
 
-	port->console = cons;
 	register_console(&cons->console);
 
 	spin_lock_irq(&port->port_lock);
+	port->console = cons;
 	if (port->port_usb)
 		gs_console_connect(port);
 	spin_unlock_irq(&port->port_lock);
@@ -1210,12 +1210,12 @@ static void gs_console_exit(struct gs_port *port)
 	spin_lock_irq(&port->port_lock);
 	if (cons->req)
 		gs_console_disconnect(port);
+	port->console = NULL;
 	spin_unlock_irq(&port->port_lock);
 
 	cancel_work_sync(&cons->work);
 	kfifo_free(&cons->buf);
 	kfree(cons);
-	port->console = NULL;
 }
 
 ssize_t gserial_set_console(unsigned char port_num, const char *page, size_t count)

-- 
2.56.1

