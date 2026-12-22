Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797962264;
	b=V0HQVdhPKt5lPVJwTQV3sW+/GsSnYZ0er+SIviiyOlXgwNj3kVMSVVKWNMFeT3iaQphM
	 845S8OmL66VKiUQpNpBJr3wx0gZFsM93OLZBMmDoyqfJ/+E1PvnMHvzlOdZxHce4xUfSF
	 8jl2d7TTded/pSW/NqkyxhcjQkqBxw4tfSk2PGzr9v0HoDR+Lih4dJOFaUMcqwUBH3Fmw
	 lgUurEOpoPCdipgm23sCIiyn6bGedPsp4tNCeTzpbRLTjA3ePbqXoOS5OHseVV5j3ugX0
	 RkBWyUCUKTOqngbYmfiFIGa73cBYiqyVVhI9HLfNS1RcOvr30Zo+AMY80/Zilnrmj/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797962264;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
	b=XuL6DRvfdqTmp2Gz//IseN+WQab2VfqlHE9pGCtOfjPwCaee4SC7bJ6zeIYxW6tIUjsA
	 5WzIxdzR9NWeo+YP/2cKngdt7+7+LuKYwDIsqZebich7sP9hYlRhGC0DvIEvr+VQCJmDw
	 leMLbdlavKIrCf1wPwmf4RAr/woOIG0/sqMgLfqYNCcftfuKpQu4X5GKEwSuPaH1fdu0n
	 0XJiUVhJ/CMeLj1ngx/L5e2TJmkg23zatSHtIc+HOQqM85Xq4/+Tj6uDgLYj120ASpouC
	 GHduxMNpTevIyKJMYVaQK47x+Y2/EVOYw17n7g9D+Rq1azBe7sSAffdb3EVYdNdjALw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx9M9GPx;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CABB606A6BF
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 17:57:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CABB606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tx9M9GPx
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso611871f8f.3
        for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 09:57:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797962262; x=1798567062; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
        b=tx9M9GPxRH1r9bEYGZqTGj13WIX9bbXATB9iUCIQI/px9mrrytQbd9uWsOfdBR4GL9
         oMCrLpXn5gOhWwtGbI61Fsydn+wEnu/1ihbOn6G432W2n4IV7jiOSv6mqlK1vrCkplaj
         qSxjM2wldi6g5itRNG72n2g49ScOLPTqtT/RobWdDS2ggx2pWUm2NCto3DNCi/g18YA6
         4yJo7eWcYaQEO2/4Z5EIHzRG9wvA7F6vgm74SrDM6yMdLFf7ycYKHCpR4icFWKt5Sqps
         Q7nroRQdqNZD0ldSXjtUNY4NUJ/l+qPPzuni9Pm+YMo5WvTGUFO8vGwvLaO3jwDoZisZ
         5pqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797962262; x=1798567062;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=v/zAPwvVgY+F5LHHMP6PczquvTcikfZnF0qO5nYlyK0=;
        b=JHAJqD3rhaxWoJ4PhBIQFb2sz66vkdU5CMCHFbW+nhlAuz/QbV9t7audjgzrroNi9o
         QICfCgKNxxfzfKfYYDeu7fxTeFbRg8g/IFZIixSem8k9ylp38p32uFhxGLpS4iDDc6db
         eSPyYPK0P7ylnxxL7cORe2RnkfNcdZgWVwYkJMZWFSRwW3biG0ZrxvVMDMpoKToRKa9X
         2mHL1+1BJfhN5IFE7B7inz8In9DwZ5vwk/smPbOM1uy94TpiEccnjnNO6auv3XfoJBLY
         6J+SClfVbu2ZZFM555vNpSy4V+wcmfik9kvRlxJLcPjEg5Esp6WY/Rl+v5SyJt7x1xiu
         ossg==
X-Forwarded-Encrypted: i=1; AL+hErFFwcONay9vXGNgUlPIz2vx693brU66wuUpLr3vdI+XJL8bE+H4GzpJIIj4+O2Mxw5PGNRny74AJ8Kvffs=@vger.kernel.org
X-Gm-Message-State: AB4q+uG4PlSah/Jwjk8HdNSXXm40O9V6PSUsVqfYbGLnfBOTjIkM6Pm6
	GxkqgBb/sa45e0V6uDTcrMOCuIEVJubdMIU72x2sEScer57ifKB4wpGd
X-Gm-Gg: AZFdTZcswjIAzlD3NE7/B3jt2UwUNG2bA1troO8WFmuG0C2CWG+ONT04AS8uAJ8dmpy
	sCCg/+txAizELqbWLf84bKhJGJnhWyUS5E2PSe8+bnvFsIW4qGzxQ+hNUuVBjeJzZx9gp+ytW1y
	EH7F46eE32Jj3UVD0JIMyAWok4ErgNN3nFUgNZlSWLcGQdVTbEh12y/njK0dvNc9la3SctgQtF/
	jZyYzoYz3SfpoOulroAO73Ha7YdA6xAy1zOcqgcluJ+nTR+f8eL/uT3E9gocLvjrSa6PfABTf2g
	7OLwSUhuTjYwl2vIV44fFxZ0Z9qtS27OM6NVgH5+fcqnbFF7oWLs4KZ/YCCIH8O1tjCSYgaHyt+
	yDRxRc4WkCnwYUQtvO3G95HfH+vaPCXp1zUED9tz2pAdmOcBOwOl+8j4S6oUHPd8ZiqvNB7Hvr8
	OftGh+CBpUlSB01Nh/JhHHiYBBOsgsBYcRORP3f5JsccWtY6io6/eHwSvseCgisNTAFtgkjaUbT
	wBVmDtUFKlsVcDDgMsUae0a6vmG9Nk9D2IA0thm5rUfM6crO0uEfsFn4y1ofZuRbaPg3Yb7mNRK
	8aKjKjkkXJI37S34pXx2DoiLzp5+v2aa4XOmH1njeCVqO3ZXz6Qj0WGFLtBmWOPLURM+GbDPy/b
	FAk2CAa46KUzkTgWbzqaNvgTJH0FNcSqa4d2pYpbCESDuSzg9hE7CT2mjTHfqGhcA+dpUEbNSom
	c5Kkg+gCnADF165WEJSev1a3eJf3iWd/tfBuTm8QxuG/lXBHYBZXdlI/01l6Au
X-Received: by 2002:a05:6000:3113:b0:4ef:f876:986a with SMTP id ffacd0b85a97d-4f00dbfa038mr5624976f8f.49.1797962262005;
        Tue, 22 Dec 2026 09:57:42 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff8a077ccsm8663347f8f.26.2026.12.22.09.57.41
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 09:57:41 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Oliver Neukum <oneukum@suse.com>,
	Alan Stern <stern@rowland.harvard.edu>,
	Michal Pecio <michal.pecio@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v5 7/7] USB: serial: ch341: use more read urbs
Date: Tue, 22 Dec 2026 18:57:32 +0100
Message-ID: <20261222175732.58496-8-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261222175732.58496-1-ms1qaz@gmail.com>
References: <20261222175732.58496-1-ms1qaz@gmail.com>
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

The CH340 has 32-byte bulk endpoints so with two read urbs only 64
bytes can be in flight, which is less than 0.7 ms worth of data at
921600 baud. Characters are lost whenever the completion of a read urb
is delayed for longer than that.

This was first observed on a Raspberry Pi 4 where heavy network traffic
through a Docker bridge delayed the softirq that gives back completed
bulk-in urbs, on the CPU handling the xHCI interrupt, by up to 1.1 ms.
With six devices receiving at 921600 baud while Docker networks and
containers were created and removed in a loop for 150 seconds, the two
CH340 devices lost 392 and 398 lines of output in about 220 seconds of
recording, while a CH343 (cdc-acm) and three USB-Serial/JTAG devices on
the same hub lost nothing.

It can also be reproduced on x86 (Intel Sunrise Point xHCI) with the
same kind of load during 135 seconds of a 180 second recording. A CH340
receiving 24-byte lines then lost 335 to 436 lines per run at 921600
baud, and 681 to 703 lines at 1500000 baud. The largest gaps there
correspond to about 7 ms of data.

Using 512-byte buffers instead also avoids the loss but had to be
reverted as these devices do not send a zero-length packet when a
transfer is a multiple of the endpoint size, which could leave received
data stuck until more data arrived. See commit df7b16d1c00e ("Revert
"USB: serial: ch341: fix character loss at high transfer rates"").

Use 32 endpoint-sized read urbs instead, which gives 1 KiB of buffering
(about 11 ms at 921600 baud and 7 ms at 1500000 baud) without waiting
for short packets. This is what cdc-acm keeps queued for a device with
32-byte endpoints, 16 urbs of twice the endpoint size.

With bursts of 32 to 128 bytes followed by a pause, 512-byte buffers
held the data back for 200 to 800 ms, until a burst ended with a short
packet, while endpoint-sized urbs delivered every burst as quickly as
the stock driver.

With this, nothing was lost in the setups above, in two runs on the
Raspberry Pi and in five runs on x86 (two at 921600 baud and three at
1500000 baud), nor in three x86 runs with continuous traffic through the
bridge at 1500000 baud. With 16 urbs the x86 setup still lost 6 to 13
lines at 921600 baud and 237 to 279 lines at 1500000 baud. Note that at
1500000 baud the buffering is about the same as the largest gaps seen,
so there is little margin left at that rate.

On OHCI the host controller reports completed transfers once per 1 ms
frame, so two 32-byte urbs limit the stock driver to 64 kB/s, less than
a continuous stream at 921600 baud. Reading such a stream from an ESP32
on an idle Allwinner A20 for 0.3 s at a time, the stock driver received
19.3 kB and this patch 27.0 kB, close to the 27.6 kB sent at that rate.

An AI assistant (Claude) helped track down the cause and draft this
patch and its description, which I reviewed and tested.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index e1b417c80..976fbe8c1 100644
--- a/drivers/usb/serial/ch341.c
+++ b/drivers/usb/serial/ch341.c
@@ -868,6 +868,7 @@ static struct usb_serial_driver ch341_device = {
 	},
 	.id_table          = id_table,
 	.num_ports         = 1,
+	.num_read_urbs     = 32,
 	.open              = ch341_open,
 	.dtr_rts	   = ch341_dtr_rts,
 	.carrier_raised	   = ch341_carrier_raised,
-- 
2.54.0 (Apple Git-157)

