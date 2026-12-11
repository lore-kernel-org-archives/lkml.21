Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023670;
	b=V+yBlGOE89X/kKK9ipJkhQLOyYr7au0l6eZKyFqSF6l3ZUzu6U7Uz+WrB4gQ/neTZTT7
	 brOgWQf514rvQDj3kIxh8SYtuxh3IJzAosVtWIDsw0EMp/CEpsRFODkjxGgCb8rc/Xrra
	 wjB7bqL876O4XUJ7/Esb+areNo3PUEnu+VunBqvG+vwnwQkfeaQQYPHDtMjQ2ZMZhVFBa
	 XoW+0n1ZpNOdAMd7f3izWkTGWE+T2F4gf6/kpxhOXJ04+eysWvhuEQ45Pxwup4G4H+yvE
	 3Qc5jCTKwmKK+cun0F9/mycQyY+3Qx03OoMQU1f2Tn0V5jWl37kTUVrTT0Nlz7RKIgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023670;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
	b=wHLwphTkgATrR+kLoN2W12pRBLphz4cdIBpj30xqybgswBt+nCB1S6sGLDjgYzQh08Mb
	 F5rKpzm0Vaz40biDVVUsLvLXvDmqm5BGltmBCG8Vm5OPMcmxchjNVv/1fqSUIonW84I6B
	 mMxcN00zTpUBseMQqtQFqrRNMWI1BhUOEc5bhn8LY3trpUrUGN/71IZlfYB6/+ukkjjHT
	 6aEKtihn25A5hKsuwWIiDARuMtut2kh2R3Z6y2kEBm2FOOqn7Twqd99CXFamSigyiwZiN
	 nO5Tf8/TfbWCBplCvAO5IdziEorybloJL5lezTEWKWYvHeTr7JRUonLImRz0bkEoXmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r977UfCX;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 340C8606A31A
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 21:14:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 340C8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r977UfCX
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c52640e8b95so293057266b.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:14:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797023668; x=1797628468; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
        b=r977UfCX0YgWUga/mbbcRiyScoBqX0sE9ag8n6qKoAbVjkRNSHJCdL/8sohwOqJoVf
         fOPqssnSvlhKVpTqunNxXfDdMMnLOMSvv8hlHKFT5yIoZ52v3jdW20tJCoEWM1q4u+TZ
         UvkrlU6RZxeV+WtqFEZpsZH3raSH+2mzzUWJH+RWJOB+dl2UijVFhTdKZIH5PGrs0BvC
         5mGC4u+JTVZCAxjL7t0/paTrSLneNQgrHiJW/dqXOXifxWeysPGNxSf9bJbvV+XXkFiT
         fEvW5rFvGKufsS+LPF0oDWCVyTttHRo5q87vUbyBuPGSqIhahKfaSfoESMCF5qoGaVBx
         7J1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797023668; x=1797628468;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iPHtIGuvNZN00QEADcLWT/l2o1V/B/A2Y0bN/pfq9NU=;
        b=IkcJ4HTBS7YQ2hSvqtQ+8xxBsnvJ3UHLLxi8XzfAPS9TWUAlbRisV4OI1KBmgjBn7x
         4KDEOBeFucnS+9PTJEFGfaejMJfBq/XFJoMLw2H1LPbtQ1DQl10wc45QNmjBlQCxUwga
         fkuIZ/f0lf2JfLx4tF+FM/HLtbDjW7TNHJ3IIK4CqECLW1n65twRBFqh2fylzE2xnobT
         zHPgMI1ZSxcFVS2Vzmj1oRYFknGTK8l1gLR18U6OTZf5eJbGjjuXhwZ6w5pkL3IVE8jz
         UQsyhWHUtx0Yh2cz5hhq8bcASd9xDi2P1MUm/S8lSjW8ZK5tOqAVesuxZNKjvCtg/zZR
         NVOQ==
X-Forwarded-Encrypted: i=1; AL+hErGVLlIHcNubRCO6U7hYDbWMCcsAXNirdeiMeWqtf3H2hAWZZbb+e+/HeXKlqu0P875l1DVRQbInqKAZAK4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE7EMO6eBclLmz+NOdd37EWrgRP1VILcOxaN9kDY7loJX0ebpUx
	RIK/5bDQLb7KUjY9yP9V3mcdv+S7oRe7KjWbMLNhDw/fcOdUVuacczbU
X-Gm-Gg: AZFdTZcagu8O3ONXfr8ZVB+3dpa0IUi5cHer2D6OQMOxoyCZ22Ls2k1cOE8/XDLeNtL
	rL7FojxVBAtN6PX16YtHBQqW1vtf2JLyr0lF67eb2kVVJBba8dio6LnuxrGYBBwN5HI1IkDVGZg
	Fr1xynnjzhjmo2t/eNcA6VWVkQEJ2xdHvRqKxZPTLyQsJ7/rbQ1Agnj84ZjVE5cR/VGfv5K67Nb
	C8nnvqakUQrUJ+WEQhV7DooY7mC2mjOYDve1RoHyAPk0q/xg6npoIQknqZb8SK8QDZJ4PnGYP7q
	8CsIiUm/82wC9l5R7/3iuP7MBITKZxLGJPyyl71jDheroAq7bijjOoXQreWu4cqyzJoxoLN883M
	rYIJG0j3w8d97R1OOyfXf2R+wHirCzp5b6egewuqvYS2b80paOkE9J70SBHhwLNrLYNRDlSQwE+
	ujHR8l2iIGzMXoKm4KKRvyFVojVCdyrmMsg2RM+zELYhyhYIF0g2Kd8bs0wjvcCrAaSnkh6qYSP
	hbnIQaxA8NFlkDwHlyKkUpriFjJNnWijzbPefoxqOWZQ38a5ClGChpzil8ZbSyOw2v+otZ+iGc0
	vd0eROYOVgngWROSzxvjbp3aOXReu6qXlA==
X-Received: by 2002:a17:906:ee86:b0:c55:4874:e8f2 with SMTP id a640c23a62f3a-c55d10e33cdmr305825966b.15.1797023668289;
        Fri, 11 Dec 2026 13:14:28 -0800 (PST)
Received: from CachyOS ([176.33.117.255])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d09931a6sm125253666b.39.2026.12.11.13.14.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 13:14:27 -0800 (PST)
From: =?UTF-8?q?Asaf=20Nuri=20Bertizlio=C4=9Flu?= <asafbertizlioglu@gmail.com>
To: linux@roeck-us.net
Cc: jm5905938@gmail.com,
	linux-hwmon@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] MAINTAINERS: Change my coretemp entry from reviewer to maintainer
Date: Sat, 12 Dec 2026 00:14:00 +0300
Message-ID: <20261211211400.537276-1-asafbertizlioglu@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
References: <bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Guenter invited me to add myself as a coretemp maintainer when he
applied Aveline's maintainer patch. Change my entry from R: to M: so
that I can help maintain the driver alongside Aveline.

This changelog was drafted with an LLM-based coding assistant and
reviewed by me.

Link: https://lore.kernel.org/linux-hwmon/bcc7ec3b-71c0-4146-82cf-05e4d9414faf@roeck-us.net/
Signed-off-by: Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
---
Thanks for the invitation, Guenter. I'm happy to help maintain coretemp alongside Aveline.

 MAINTAINERS | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/MAINTAINERS b/MAINTAINERS
index 7a91924d8da3..10e58cdf1127 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -6910,7 +6910,7 @@ F:	include/linux/coreboot.h
 
 CORETEMP HARDWARE MONITORING DRIVER
 M:	Aveline Noir <jm5905938@gmail.com>
-R:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
+M:	Asaf Nuri Bertizlioğlu <asafbertizlioglu@gmail.com>
 L:	linux-hwmon@vger.kernel.org
 S:	Maintained
 F:	Documentation/hwmon/coretemp.rst
-- 
2.56.1

