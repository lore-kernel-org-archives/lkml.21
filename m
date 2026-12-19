Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797720898;
	b=rpbPljfUyL4oSsZuu1LeuObrhT4/J5Donc0wUH0wDox7TKbzubBhkRcVXgBlDB75w19/
	 W+X2Ltwib7XI9KPua1NgvdiJdlBktx4/saytOBwO6oMyZWUfmnaDItMQ5/W5AErJSO8BZ
	 ZZuWvNsDXoGaYZqiTQtvLwMG1vfNrUJ2ZWpkWzi2XOJ9grYJJyvXnEQoziCtTp0Vd4eMr
	 rBYexzW1fXCsgmBGrE5PSxknGtaqgxlpEwNcMuRRLVCw2/GZsitIHo0Tev6lrYLncNle4
	 dVjFNfeE9MyfKDSlLgKxXiSI9oBOM41oSqgLI4eS2Zv9vohfS+Cq02MhiT5bqRLh3Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797720898;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GaBNK594yB4fZWJXMTEwGbiqbdcq/eg1lC+La0gh+FM=;
	b=0eFDvkkkxUTtaIZK8jLWyReK/TEzzrCToqLH7kXJkvuA5hczTYSrJxzzB9z/7QMizHMm
	 K0vtp5lPktdrfkLMdmTRQrEinZhthlLtGEhKm+64Rf2/RkxRSUAEaY+tyhWMHk24zCt+B
	 mSvLQM8sI/GwW709mhQUXi3RvA9YxOH8f7QfqzctpQMU8u+dTsJq/pB0/VvtIobXJLOkV
	 n/FRqKNXM/rSOmQ3KNNi8PTn/SYDGVKyVuMV1IXAITPemdvOCHU7sLHiUjlfgPr3ipvgy
	 JWHHaOWQds96Equ3+EJqIHuB22mfb45351hkcGuLHTnukedjVC1ywrbdacdUO3X5LCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUAcWUxh;
	arc=none smtp.remote-ip=209.85.160.50
Received: from mail-oa1-f50.google.com (mail-oa1-f50.google.com [209.85.160.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 057B2606A69F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 22:54:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 057B2606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sUAcWUxh
Received: by mail-oa1-f50.google.com with SMTP id 586e51a60fabf-512d4493c85so209910fac.3
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 14:54:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797720897; x=1798325697; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GaBNK594yB4fZWJXMTEwGbiqbdcq/eg1lC+La0gh+FM=;
        b=sUAcWUxhIENqIfXUj6i+WbK9X7nekOx221ADYiCYNfVRKbVz8SlYQ4foJ7j5vXZFLm
         WizUnlpMgeDb6UpEGv+OPaESS0agDmorzXv55ckHhp6OkxNEcs3pA3Hq2Vw+6P4sZojx
         2FWoMzNjGxyEu5CCBGIdrZ/f9+7bs68KdUp6YK78oixBhT/qi8sBBLsNeI5Z0XaAsk8a
         FGIoektlLig1krH0RXnUndfoEO1ERpGR2m+JZfQiM6d4Z+TLGLOUvOdm7uLbkDL/dsEp
         IXU7ATFHZmSCWs7mVwDEoNKal12c7bV0wPIOCo+KGHEm+MiIRER4JStP5vnGfJ8Zw4ut
         lhVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797720897; x=1798325697;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GaBNK594yB4fZWJXMTEwGbiqbdcq/eg1lC+La0gh+FM=;
        b=f7VEuY5EKopjKMLZMTl1Dwbp17gG7qRuu151aSfqPKd7R/lyk/Gt16OnhB6XQgsCm9
         M+y9Nq8D7r+79qeefTf1onao3GOpjRfDDS4iaEmvsrINbIUh0te5EL42nhHkPDM8hjCA
         92ZwQMJWOQMtzO5vVF+KyXrH49DrrVW2ekI1GuGjS/5XqcB4jdwZZj0Kstiuxo2syXhM
         7eXImxxO8qbW+JPPItKZ7tyD1Y3Q7Mds+fYhgsSyfztrvghSG6MImi6zwmw4zEHfT6ce
         LVlTpk0QgOJkn9XpzQ9KDUIg4wySNuNu10ahrqTWpQqJpV3TIBZtiB3NN50GGei+umXk
         H8GA==
X-Forwarded-Encrypted: i=1; AL+hErG1qbfbc1y3lcSpBAP9rcZDP8IFq5crILSjuNEGn5H27AGg9uy95mpuVN8MREtrugzkG/FMoYEgoiFbcD4=@vger.kernel.org
X-Gm-Message-State: AB4q+uE1Yk14dcv46idz4ritPuBKKJGsgX5UBPpztD1+kmjTXOZIZxY3
	w77AOQkadXyHd+0Eu4gu/XXGWiWRRJ17mxX+yGF7y2xEQeRO9+KQD0kA
X-Gm-Gg: AZFdTZchrQKxxG8q0xs7AW2rFf+C3Q9EllIrdTgPtQHJX8kJ2Me/Tr01O4MxlBS0Ptb
	JgzBP610XcqftaE4iL78IElPmoYyrbaoX4XV9RgqEI1HHiSYbU0YjIhNs0sjMLxVFmyrqVd0lJJ
	O87SwlhaFyoGnmRCgkeBHtwBugzVnUFjI1fVn5xDQ67fb0/LIhy2TKwtmTBHME+KG5CrGO70mu9
	5WWqMDK6hVE2g+XIJChmq7OCzJub9FcvnZ2uSF3TjnMbFmLyCc3DVyjnlJzeaY/bWsnn+wUirDO
	2TUovn+Br/lnGpcq35DCrMXUnWQTa0LXss2Xn0QnNa0q3fgqkH//3Snnru0okcA9/ygEqwrX134
	XZKHyhQe0YGPBLYrte5CPY2P5V6uZNsZ1g9Gf3bLArcUfYVyrxKskWle57etgpSTnPjQikBxOCG
	Jj/Db3rwPomtru6ktVdKjA0g/XvtVTF9PSAuNkjgCxtsVtQ+8YeD3czPljOB0Vap7ng8fLGE/iO
	Or+BKNj6RdSHUTNi+gKLBleWJ+c8hIrneNIzixj117oaPbQ9Y4FptO9RBzTjFeIZGDXr/Zajx+0
	YlXhmPhlIntLiYztBCpFr6owjILD13iaCqibJXLic/ZQGPD/ND5uJLNLHOfMhtEW3+mHiQF4UNS
	TU2+PQZ4h31E1cH8Pk2yy1Mbz+CrhOzItgfSWz41PmPp5HDzvAqMMi0qwbrheKA+HaJ7/K50Lj/
	8snyhFSmZyc5eig2idmV08PUHJXK5LtA/yazLCuXZYOsbwE//KCpaW98o3oWTcTP1Ue6gv38uDc
	7zrKOiY5cIXz2piVyAcFoe/
X-Received: by 2002:a05:6820:c85:b0:6f8:a519:d930 with SMTP id 006d021491bc7-72ee755a5fdmr1637184eaf.34.1797720896955;
        Sat, 19 Dec 2026 14:54:56 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm3278501a34.3.2026.12.19.14.54.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 14:54:56 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Sat, 19 Dec 2026 15:54:46 -0700
Subject: [PATCH v8 6/6] nvmem: u-boot-env: propagate cell registration
 errors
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
Message-Id: <20261219-submit-nvmem-provider-lifetime-v1-v8-6-fefead5f6833@gmail.com>
References: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
In-Reply-To: <20261219-submit-nvmem-provider-lifetime-v1-v8-0-fefead5f6833@gmail.com>
To: Srinivas Kandagatla <srini@kernel.org>, 
 Mathieu Dubois-Briand <mathieu.dubois-briand@bootlin.com>, 
 Michael Walle <mwalle@kernel.org>, 
 =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>, 
 Michael Walle <michael@walle.cc>, Linus Walleij <linusw@kernel.org>, 
 Bartosz Golaszewski <brgl@kernel.org>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Miquel Raynal <miquel.raynal@bootlin.com>, 
 Paul Cercueil <paul@crapouillou.net>, linux-kernel@vger.kernel.org, 
 linux-mtd@lists.infradead.org, James Hilliard <james.hilliard1@gmail.com>, 
 stable+noautosel@kernel.org
X-Mailer: b4 0.17-dev

When registration of an environment variable fails, the parser reports
success with an incomplete set of cells. It also leaves the OF node
reference for the rejected cell unclaimed.

Return the error and release that node. The layout core now removes
cells added earlier in a failed probe; the legacy provider already
unregisters its managed NVMEM device when its probe fails.

Fixes: 7c8979b42b1a ("nvmem: u-boot-env: use nvmem_add_one_cell() nvmem subsystem helper")
Cc: <stable+noautosel@kernel.org> # needs preceding layout-cell cleanup patches
Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/nvmem/layouts/u-boot-env.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/nvmem/layouts/u-boot-env.c b/drivers/nvmem/layouts/u-boot-env.c
index f1fb206846ff..96be020f0fbf 100644
--- a/drivers/nvmem/layouts/u-boot-env.c
+++ b/drivers/nvmem/layouts/u-boot-env.c
@@ -55,6 +55,7 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 {
 	char *data = buf + data_offset;
 	char *var, *value, *eq;
+	int ret;
 
 	for (var = data;
 	     var < data + data_len && *var;
@@ -80,9 +81,13 @@ static int u_boot_env_parse_cells(struct device *dev, struct nvmem_device *nvmem
 		}
 
 		if (layout)
-			nvmem_layout_add_cell(layout, &info);
+			ret = nvmem_layout_add_cell(layout, &info);
 		else
-			nvmem_add_one_cell(nvmem, &info);
+			ret = nvmem_add_one_cell(nvmem, &info);
+		if (ret) {
+			of_node_put(info.np);
+			return ret;
+		}
 	}
 
 	return 0;

-- 
2.53.0

