Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672459;
	b=Mns92ixavt6TBK1CuJOVpOSoEGEmPLfW9uMzjk9WFJQTVjQ1ve+lSgmzdB8ZVhL97nRu
	 u8smKfLC9OYQdaBXDcqcQxuVDDMbeqGwL2JKqIDromd/TmQGgxvE6s+mYy4OobYCrOyoU
	 j5e9F8eo60i4dkLy5QVmU8O1XJsnF93OUjsBS8n1nU3pHb+lyJwKQPqVP73l26VLDu1EH
	 dKoZTPVDThLeQASjTWgkwKW7VRJYABQknmLw1wmUp5mjG4wjSN8iLrIdua6Uzwy7wTby6
	 61zOxaLBAHd7SkCNrVA2D+RH8p6/r5VUVBUa/5mb2ipzPxoqjGFRHWM8owAPqbmseLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672459;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
	b=PBwNSIVswG0qH4nV4gp49rneU6gcaSrtXZSUmYLmhx/Ces9REuu3MSnhkqG7fTezKFNw
	 VHQFfJS6vokNc4EOE8aP2OqIuAjFDNvCgflP1EvNDmzGjoWzoZ//AoZkLCCZ/XRQREa2C
	 5a/Avf5vmK/yh3NWd7zIPvf9b5OmazU5biZjv5Eod0sufyopEs6BjtwYIlUVLnhDV5S9K
	 9d5QcJDn3wA/wSCg6tEXjc4vrULd+Ua76yLWqYfmeqUeO50/Z9wgXFKaodRg7s87mYMpp
	 vQJiH8g1jlSZl4resQM0oUewLIKlI06QcwNJjPu8kYzlMxIa43Chcu7GRWsIPSYI1Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3QM2ovL;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68765606A69B
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 19:40:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68765606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X3QM2ovL
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4a357b1c649so2196125f8f.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 11:40:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672458; x=1797277258; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
        b=X3QM2ovLOvjXSNMUdI6wTRkL2ewEkz8DFdRB8QWnEvuLIYrNPb2NpiWdTrg1z/PiaF
         9ekROkYVm7KCY5dWtvPt/UYCSEqxWkNPmIMShv9ljym/QQLkZIarqP6T5BwE/1/sYf+T
         N7atn3Yd54mV41BddUIZjuEdJA90U7vDQxz+xhE1xeC0bVM4rIcsA0JjpJR4OEmlZDyH
         ckk/7jE+Of2bJRmolInf6o2fcFYhvVef5MbRMsemsHsX6fWB8FN9E7tbRL1IdEfjL8HQ
         nxItvyDaUBi8BBvBUm0hwluG6+3NCcLmWz7X7bVYDiKWLWAIU4ELOp2rFUkfA2J+juYj
         e3Ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672458; x=1797277258;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=f0YpdeySVzAbOjsNvdUCdtMg7ntREpwlH8CidKJD3ag=;
        b=ybJ5MnZkzBLjVA8gCVEeBJSLjzeiqklkG+1TVhmR12qFCAhPx7nRvHvZKV/mKV3HsY
         ErCMeuKxdjZGYbvvfDi9eJkZNbTMQtGisJsVT/gixXbvBGQcUTsW3HpdEp5d0wyzUIE9
         PbrXwXfdSPy7l3NvVofYARWoJisXiVRqzNVx60bWT5qLbnyu1z//pFP3GoAU4AzM2KzB
         qQrDGIrDoa9TVkRtso9rRgbbLMP7fZoNi+khnTxd+j5fJXtmF1Dk0lxyDV8HKsiRrEqH
         yye+GjMY6Sedjv4Vku4siwaTBbAv6X8ukrqQdGfbhQp+RLzGa8HoPAvO1zVlofQMUCcQ
         o33Q==
X-Forwarded-Encrypted: i=1; AL+hErE3YpTQYIb58uCAVz/Wh3dCfmL8Iu5Ea28yZy7e+WT38lImNOwmUwhSDRo8lggBdvPP1fLhYJbN3DLUH3w=@vger.kernel.org
X-Gm-Message-State: AB4q+uHXsRq8qlMBiFbANweMy80r0o6HJRfuJBh4ENWTK5OsItptaCuv
	NWR3IgZO1U6eLmLywenUZOZtMZLTUSDSzsy7E8rLBXC0NQgJB8zvQIR4
X-Gm-Gg: AZFdTZcbKRYhfa8KkjhQW2EmocI5vgoDQY9EisomGJ95tmfT08KtLmL0mMbcCHGNUn7
	iVRbNInJoxzbxG+4PwE1hnsd2DKGwDn6Mb58AAl7JmRbI1aAjH/67rA80ft30Qdf6PmHWGV0RX+
	62EMgBl6NziraxCnYt6111gZz2r/VqGp6+usTxdNB5Wjz8IcKCwSshs/tDu154tPAS5LHvrpY7Y
	oLkC1seNZuymUsgiZIL/7rIN1GgyUmnqcZ2c/enUvCsDiiVFnhGOrZq1GmGP1lNpdZGanqNxg1m
	HQLsPHo9WMlYiusCp1olVni206nEE1tltOii9cDg3onbpnZAxhABf7vsF+4b9GuFUCzp87aB6Il
	uGimBqvdctpo4FtHdeWRCo0qdmqpk4HT5OLGKCGan/NSjEBOY372Yg4Cp7D6kx2X3Ih5GgxG3iD
	XQ5K2cvLfbyMUyeUU6UoFJDv/jldMVyPiXHcyYvrBnvbEMB8tdx5pBh0UpdrYdKwJ6Nr/lbSz9I
	XFYpzojZVXgurn+pXLB5JdJgk0R+9uz+mQHwnxuINcGLvJHDVSJvz+Yzca6vRdwuBkXNLPMVZs5
	U/KteXmpAkM2HVigRfaU3HBlJ4sivJBn7zmiyHoZF9REvm+uZZ0jncMTozRRGk7NcA13HQDhz63
	0seCU4RE27rds/hql1wqMY5/njMvJaKDXEWag3IDcDfZ+0tf/nkOFmV5vt/W8vedvl8SvDx/fjJ
	jChn/lUOV3Z3exHL6Uj+MkUVMjHPIts1/+bA==
X-Received: by 2002:a5d:5f05:0:b0:4d3:ef3f:34b9 with SMTP id ffacd0b85a97d-4d3ef3f350emr19922770f8f.20.1796672457833;
        Mon, 07 Dec 2026 11:40:57 -0800 (PST)
Received: from Mac.localdomain ([188.121.20.5])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d172e41d76sm24816049f8f.23.2026.12.07.11.40.56
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 11:40:57 -0800 (PST)
From: Mateusz Sikora <ms1qaz@gmail.com>
To: Johan Hovold <johan@kernel.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Mateusz Sikora <ms1qaz@gmail.com>,
	Willy Tarreau <w@1wt.eu>
Subject: [PATCH v2 3/3] USB: serial: ch341: use more read urbs
Date: Mon,  7 Dec 2026 20:40:52 +0100
Message-ID: <20261207194052.24897-4-ms1qaz@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261207194052.24897-1-ms1qaz@gmail.com>
References: <20261207194052.24897-1-ms1qaz@gmail.com>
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
for short packets. This is the same amount as cdc-acm, which uses 16
urbs of twice the endpoint size.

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

This patch and its description were drafted with an AI assistant
(Claude) and reviewed and tested by me.

Cc: Willy Tarreau <w@1wt.eu>
Signed-off-by: Mateusz Sikora <ms1qaz@gmail.com>
---
 drivers/usb/serial/ch341.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/usb/serial/ch341.c b/drivers/usb/serial/ch341.c
index 569f4aede..c9ac114b8 100644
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

