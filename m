Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795961215;
	b=Q7ub3lzKHEdd2WFw6Gftj1dQPJlZ4Kz47Uy4ahcpJf3pGh8Dh6eeDR0yVseQjTiy/pw5
	 RK46CrXZgIR3SmgO5U7lcmIYPSnlTxuhVxTaercPD2/L1eEUR7XNckbgSESgYxn7fMBQj
	 OREKYe1VWllmMUTKxqBpCqoP2c6/BaQPpFawn+9gsuwbbjMKWfjhBHrYOC389u+pTgkjS
	 ZZ4Wg5RLeTbuElLxkMNSVp4sTtMmrEDk24OKb8s5+SVfEDyMgvIJRZ17nIQ97g4PDkaQn
	 Mpcw+WnrUBp5r08eJel3OnKzgbSVqUnk+n73YPt3sKmfDJv8Q/n4l8NWUqZcYh7RLcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795961215;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
	b=ediqgkd8F1baMAZ/pYUoXwdOZgUm+hu8g5BrkuS1a9BowdJgW0aZcjw2ih93B/rJ3L6Y
	 miP9y77RCVE0zfcqvcwXXsIghsP+/jinkl/KAd5wRMqhF0ERZRS2SbQhYqtz3NFhUuIgF
	 vzpLWNbFRqXCewMvxJXnxBv8r2w6V0i0Ccgu/6yp/yEd3dJeZXLggTX+jLJhGNYvm9Tp5
	 /eKpW/XlLmhq78ibU4zXC3TANPmzgJzBRR50PUAdjkrndh8IJIsxy3sx4G7Aqxxmiydzc
	 0XL7JBEHel7DfD2qI6rPkoSmbY6V84y/V3MbCeU+jKwFl/HD/K8yIemc1PiaMo7usGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7AE1606A31C
	for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7AE1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VuXDk2Hx
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1aefd1bf74aso5642677c88.1
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 06:06:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795961214; x=1796566014; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=VuXDk2HxiHeYMD5gIcsBJC9AoB/p1g1ADphD8RZfFkFxC6QjL6UmqDKOSg0vOp7x9F
         72RUuBzV9FmK+Ljg2PXVh3Rthn9ZINFdS6CStctIEgTd9hFouCV3f1uzpYLWSMBH/Vwg
         eFYJILOi6uFfXuKnvZd+6PZIoBDd/v9zSsOn7d7OyV39NbhoS2VW/SVntA0zz/l91uH2
         IQPxwV46ZOzF74fZ9BAX73dZsXBRVzHGdEvC6z6+uegohxXTMzs1GWvu5Z+XnAVHtuZx
         7vmY5pTmBT9o5AvMiBWfuzV/aEccZQZhVWKh16opmaAO3LyQTikN+oiz+llmtql1SJUy
         XGMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795961214; x=1796566014;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWWXISWThF1jLJJrf2RzSl1SbomM0g/uqWUpnE+qjPA=;
        b=SDmvEkWbYZHPf4YyJDf+w4wcNNux0YExlJYogvHurFJmCLtkC4Wtgm3mAZ0uUQpJOe
         1SQzXw14dZDq+x+cWUHQQgquG2S4cUQU5QzlQYqDZ8alxQR42uj4+VUmwyvdSYZO4m1L
         6LC/R20OEwabW6o4YHaIUpjuGZVdj5/uTgaC0ai46KH/AfDc4tPWF6bLGYZROKTX5Thi
         SArCrJi1pLkqmBkMPUWzM3ouV+bOr66th75lNW8Ev60pNNhtgAYfbDCH4vGLB9MYJGgV
         fnTgPjyeMIs/Qd3q5aD5+0jV+KcB3wpsTDL1DFC8QsxawtSSO1fL71itphLCHiLHbpk6
         Jlfw==
X-Forwarded-Encrypted: i=1; AL+hErHBxDT4fenIBOzrTiMqFMjwnkqMv5Y7Q5ohllQlQkNMmcQxnaXW4OuzqeOd4m3j+Vpefgs1PXbnX5YBteM=@vger.kernel.org
X-Gm-Message-State: APuU4Z+i2wRibvej5wbg5iWMCbsU3DMhFixbVlEc3P3xU0sjtGV1SbDM
	opIiFu5662n1/jyWBm+PUylF2KQwlLgEg5vLGQc1LIDTxTVOEMgmZT4W
X-Gm-Gg: AZFdTZfyg7lN6uPRUAAwvzkmAlf2KWCeSZZFQLLh0/q+zg6D68nOfY71TUUnLFcTsCk
	BjIWAqdEcgejYeVfEyZoPHI2XSy+LjMLdisr93oynrFdFvBGV46jAW41SY8vWfrFoXT9Acjt9Ys
	ev+BX/N6FFs8Z+wrok+9vKfTlvC7jnAkYUPUk2AJ7J0yQy7SQzYSiWoujiplqcjgl9Buoe2Jrdl
	PiDHk60K7Nj2U6+fb91mKGW3QPGzwP5og47m2AytefM/vZDP2fmqnsk0DskJVdFTpLRkKgJAAlh
	Eu6jjYpKwPU3J/KDvXo0DM2T8gla1DNCq0OOPpu+i02fIuwywO+4D2EL4cks8/2JktcHHOQeuWb
	eWnzo68rdeNnyAd/FXYXBXnJ7TyvxRziSPHeTJOliHfYKCank7+HuclWxJKVJmNs9XyIAK08aAR
	J5hbiMDy77j83xxRDtXKdSIxUvJwfdp8wZpnsPsyRP6zl7srQ0Sf0FookidG6SgZxzRH2wdH4jg
	r2E6AA+hHGmlkUaSTDn2PnI7F8FgYkU5WQQvjZAx66YsSI6Pa75SqXCMthqhRVItKxpBSaohiko
	Tgjn65wOczomHzFRrrB02ONnbDoqJAXAJvNPG7n4Iik5pO9p28F5Yg5SjBiXwF4JeKs/1Bq5OHc
	kRVqcnUGbA4Bn9ZFPQk0ztTnOILyEHJoeh7GjQw/D3kES5ZA6B1/Sv4ep0w==
X-Received: by 2002:a05:701b:2319:b0:1b3:a8fc:6306 with SMTP id a92af1059eb24-1b55247e725mr26457795c88.6.1795961213927;
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
Received: from ssslab.. (ssslab.skku.edu. [115.145.172.159])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556840494sm71191594c88.12.2026.11.29.06.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 06:06:53 -0800 (PST)
From: Jaegyun Lee <dreams200260@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Neill Kapron <nkapron@google.com>
Cc: Jaegyun Lee <dreams200260@gmail.com>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] usb: gadget: f_midi: restart IN transfers after SET_INTERFACE
Date: Sun, 29 Nov 2026 23:05:55 +0900
Message-Id: <20261129140555.651497-1-dreams200260@gmail.com>
X-Mailer: git-send-email 2.34.1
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

When the host sends SET_INTERFACE for the MIDIStreaming interface,
f_midi_set_alt() calls f_midi_start_ep(), which starts with
usb_ep_disable(). f_midi_disable() is not called first, so the IN
requests stay in midi->in_req_fifo. usb_ep_disable() gives back the
queued IN requests with an error status, but f_midi_complete() only
resets req->length on a successful completion; the -ECONNABORTED/
-ECONNRESET/-ESHUTDOWN branch handles the OUT endpoint only:

	if (ep == midi->out_ep) {
		f_midi_handle_out_data(ep, req);
		/* We don't need to free IN requests because it's handled
		 * by the midi->in_req_fifo. */
		free_ep_req(ep, req);
	}
	return;

If any of them was in flight when the host sent SET_INTERFACE, it
stays in the fifo with req->length > 0; once it reaches the head,
f_midi_do_transmit() returns without queueing anything:

	if (req->length > 0)
		return 0;

Since nothing is queued on the re-enabled IN endpoint, no completion
ever resets a length and MIDI output from the gadget stays stopped
until the function is disabled (disconnect or SET_CONFIGURATION).
A writer on the gadget's rawmidi device blocks in snd_rawmidi_write().

To reproduce, fill the IN requests from the gadget while the host does
not read, then send SET_INTERFACE(1, 0) from the host and read bulk IN.

Mark IN requests given back with an error as free, and restart
transmission after SET_INTERFACE.

Fixes: e1e3d7ec5da3 ("usb: gadget: f_midi: pre-allocate IN requests")
Cc: stable@vger.kernel.org
Assisted-by: ZCode:GLM-5.4
Signed-off-by: Jaegyun Lee <dreams200260@gmail.com>
---
 drivers/usb/gadget/function/f_midi.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/usb/gadget/function/f_midi.c b/drivers/usb/gadget/function/f_midi.c
--- a/drivers/usb/gadget/function/f_midi.c
+++ b/drivers/usb/gadget/function/f_midi.c
@@ -299,6 +299,8 @@ f_midi_complete(struct usb_ep *ep, struc
 			/* We don't need to free IN requests because it's handled
 			 * by the midi->in_req_fifo. */
 			free_ep_req(ep, req);
+		} else if (ep == midi->in_ep) {
+			req->length = 0;
 		}
 		return;
 
@@ -412,6 +414,8 @@ static int f_midi_set_alt(struct usb_fun
 		}
 	}
 
+	queue_work(system_highpri_wq, &midi->work);
+
 	return 0;
 }
 
