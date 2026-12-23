Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798046661;
	b=Wg2Xw+FUyrWsU7D0EbEizmsfkHOofjOOXTHSmtGPERZ/XdrNUSEOeI0HjYiygQjDrrQO
	 7XBJQnj/M7wh8CpSg7a5lyzBL/7pPjbjqBVu4J4xaHX5Yk6hwowlKqh0I5Tat/wy/q9NQ
	 H8OQPHRLEQYqTw1UsP01LibmAwYM+m8J8Lo7gLYgdJ0Ydeg3CnrrRuQBwfglc0Yin5RWm
	 lqmBLPEpPw9pGJhJ1MAjDi3WhM2p/xbiLyR8ZxujO7MY/KCeIbC3V47nv1BDGK/jbennT
	 8dB5XH1NWP2zQY1SC8sH1wy8H4N9+NuPr+EXPdDVYywC+o5Or5r5BOcGGujg/nL2inQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798046661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
	b=ianV4nZs+6fcQBkekfDPMXtNF2YtKmYYI85yXFMs45sozqFxkPukEL1fuy00GU+9ukgB
	 +P4bl87W+FHEtO/2/l1wL46MIUTtp0MT+GiurC3AJnwFQ3qM6FnmOTqMG95r7rhlc17by
	 uOiDFHQGHmn0rJ87dcHykJw2XGxBlXR4BHZ1tvUiJDzEll/9BdlrcDmgGKJUOPK/uqiXl
	 G8V29G1yY7S3Q1k+cyeqwviAIQyIwe9x8CPKqINb6186nk9/AbASUyMmHkxDMv45LC+w6
	 CA8akTgV6JtUisMRwABFlG9OMZi7JBukg70XDXdzsV/pFAz/KtPtwBFaWJObt+obkJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amarulasolutions.com;
	spf=pass smtp.mailfrom=amarulasolutions.com;
	dkim=pass header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE847606A31A
	for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 17:24:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE847606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amarulasolutions.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=amarulasolutions.com header.i=@amarulasolutions.com header.a=rsa-sha256 header.s=google header.b=p8ZIwtoB
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bdbc3dd062so15368985e9.0
        for <linux-kernel@vger.kernel.org>; Wed, 23 Dec 2026 09:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=amarulasolutions.com; s=google; t=1798046659; x=1798651459; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=p8ZIwtoB/LN7tt5ztoY+pJMA28VulmqalkMCz1PWnWXBlwBPjj/COL9wk6ge7Ydc/6
         X1ZlIuCfXkkFCES3wJNdXBd1E2ty5Kr2QdQkLfqmROH43Rs/SPxKr4wqS5tZz8rjQ/dN
         4eB0HX6oYQTa/+Vp4/bPetwuFRQl+5VkOGUH8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798046659; x=1798651459;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Pv1i/TqpQQT54bGCbxIOqxwx/t8YyFB4uNPwis9yOU=;
        b=luO2+t2Ov/0s+CfWsDX0h4bpxvKQu/I1B261O4vePoQysSE6/B1UGo5N/iN/5pA7je
         SiB6QTtu/NBCYc67Qw1Z6cjeDRjIO9VjF4fvysoHjeokNRMlqRfaZMmjmrpFcsTrJyK9
         9ied5NcLVuRxshSTXeF2/HUg9vE5G72XoBif4yOeJ+ljunhUS4yfr78H2S1PD52juBDW
         e1/JmjkF1bjBXKn3yZBFI9MeVBH5r7yCthqgaOlNsvT2xGHK1OAee7GhoW+FsUZ61vHY
         D2XxouS9g+mcH81STgk8Gf1T0TehhUTcXj6VOFoX2poIj+g9FiTgCUD+RCEaqaxxIQbi
         VAEg==
X-Forwarded-Encrypted: i=1; AL+hErHMFq/AR/dV7DZxyMFiiSt49JIMIx2Z3kCSnJG4xe4JtSoDqakosJbniIYETDukeuMv9+l4ZgMY/mi6xEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uGUn0dWRo3e9KgUmVR4miM3yY3YdjuqxSJfLvRvqTiCceXYbDA0
	P7pa2pIr/aivh3WOqLUBqFzjvZMCv7fDVcFeztesFNIhmnFwuSmJjr5ShyvQdP1ypRc=
X-Gm-Gg: AZFdTZdY5wX3KO45SJD15inlPHkObn3I4fjXl0aHKFgwc1dTakbTUMI/fg6cBgpXz9+
	hVpuOt6tKZO9KERpLqBfv9oe9FoLssGm6IthDRDQ2Imj4O196gp+cS5RnPGwXpgrZa0pKNTyqlR
	4JC/nujQJORr3NwUVjxUmg9KaMKXf7NerIsKtKiMo7AMJHHcjYAU6NJDW5i5jaZVoiiOWtHECZB
	A/poyp0ojzw8jPaN5fh0UFK0kwqM7nGevHnrZhfUj2AIgAASR1ONIITAIk2Ai5HLkVPLQqO3xQO
	TKPI2QprnlwNmt9g+tPVz4GPB6jRT7+V1HiOYd7n/D6psDJL8Awc11nwGu4oUdofcHF3YjcXIoF
	ahfzlf2Ek4t0Ra7UV0Z7ZeBPry2oDW1E44FY4gBKyiQUVUeITdnVmnfGH6m3tZxWXx634HpsvP8
	dZFkhPe95p/6wywSoDJ0PBXyjcp+waT/6LgkqtBmllayVm+BvxX8zq3QYXareKM87E1v8m7pNNg
	S5FxPY/21RC5ILLu8pihc5AXZuIc/gcoUMpHLXpzm0AzhbqCS7ncc0oFg5e7RN5cUL8oo5OuT9G
	awdPh4b57V4Gstz9MQfaSEGEH/2hubuAo8kk1rBvFawh7Wy9AdtxU5TJGd5gzG/PzKZdAW3jDj/
	KO9+YevUPSoifrf6UBEPk0Ma3zp3dsspUvuZYXtLjmDm7+yAhhmp9WyvAdZwlstGodh3GCq4aH/
	XNwPdgvBSWElvb5JBuTprh7uqbcWiNJMSnLf68bx4vHpyj76RaEA==
X-Received: by 2002:a05:600c:310e:b0:4bc:3ac7:ad24 with SMTP id 5b1f17b1804b1-4bdcf8cc5f5mr127006355e9.19.1798046659210;
        Wed, 23 Dec 2026 09:24:19 -0800 (PST)
Received: from dario-ThinkPad-P14s-Gen-5.homenet.telecomitalia.it (host-79-50-119-237.retail.telecomitalia.it. [79.50.119.237])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0e76c8086sm10476614f8f.55.2026.12.23.09.24.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 09:24:18 -0800 (PST)
From: Dario Binacchi <dario.binacchi@amarulasolutions.com>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: michael@amarulasolutions.com,
	linux-amarula@amarulasolutions.com,
	linux-kernel@vger.kernel.org,
	Dario Binacchi <dario.binacchi@amarulasolutions.com>,
	Alexandre Hamamdjian <azkali.limited@gmail.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Jonathan Corbet <corbet@lwn.net>,
	=?UTF-8?q?Kamil=20Go=C5=82da?= <kamil.golda@protonmail.com>,
	Kees Cook <kees+treewide@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Simon Budig <simon.budig@kernelconcepts.de>,
	Yedaya Katsman <yedaya.ka@gmail.com>,
	linux-doc@vger.kernel.org,
	linux-input@vger.kernel.org
Subject: [PATCH 0/3] Input: edt-ft5x06 - fix report_rate sysfs handling
Date: Wed, 23 Dec 2026 18:23:57 +0100
Message-ID: <20261223172403.8502-1-dario.binacchi@amarulasolutions.com>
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

The report_rate sysfs attribute is exposed on controllers without a
report rate register and accepts out-of-range values on M06 and M12.

This series hides the attribute where it is not supported, restores
the range checks and documents the units used on each controller.

The value exposed through sysfs is still the raw register value, so
the ABI is unchanged.

Tested on i.MX6ULL and i.MX28 boards with the following controllers:
- M06: values outside the 3-14 range are rejected
- M12: attribute still available
- M09 and generic FocalTech: attribute hidden


Dario Binacchi (3):
  Input: edt-ft5x06 - hide report_rate when not supported
  Input: edt-ft5x06 - restore report_rate range checks
  Input: edt-ft5x06 - document report_rate units

 Documentation/input/devices/edt-ft5x06.rst |  6 ++++-
 drivers/input/touchscreen/edt-ft5x06.c     | 27 ++++++++++++++++++++--
 2 files changed, 30 insertions(+), 3 deletions(-)

---
base-commit: 204d9a62039b78714199e4e77b03d07618af1f3e
branch: edt-ft5x06-report-rate

-- 
2.43.0

