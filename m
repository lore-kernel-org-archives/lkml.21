Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798383123;
	b=w5sLUeXyR1ue9DwJxwSosgHoWeylFRizXAHaaqj/lVv/5mofTPzXnmqoaS6wFM+AiihM
	 upef7MXfX5ajnXzGSrtlDyAzpyA3O8ldmt2s8qp+R+EPo1NnSz5TeDP1Gp/cvhSxez9qK
	 hpP1K7XPP5el2tW+faFG9opWfiDBnXAL+ti7iDZjtORSXk2hVkptTCQOyVuTsBxRKb3rB
	 7tTG8GBGurFZKx/6wFJUCPjwgHJD5YuVLr08O1P1INlfDYnkPBB3P/fgVXgv2nw+R1z36
	 +Tq2uyVXQit1Jnve36H55K3eT/yaMqjGQiXQyfCda+Wv9WUKtCTKbD8Xq+Jf1OCUjhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798383123;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
	b=5aZd4iWVv6ZZWK81PgyynUCBKAmoloO/9BFE2sQPubBZgkZP2nIW3TLN77VH0fz33oFv
	 iG9Sw6VI7eKEQPiOauHjiSmQK/KStyMJhfKVdVKTadNTtHiUVqgCAN8EtJIcm45QNagUg
	 xFuGoGiU/6QjdK7M7+u0sdPJxvZSeJMRuHZArD9WFK4C35ew8sl11yahwfSOMuUrtM/sh
	 nvOYdJ+rpQlXF80R7IfCEuDEVu0+0ajtk3MhCZKerQIg8HrYUSTj/4BmJhos8zT/UqxFu
	 A7xFw3L8rp/VWxSNg50PGAi0RHNkifEnDrdzKiCN/YJnsa56cgN8/ws+WP3SUCiyK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6g7CLTK;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E10E4606A32A
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 14:52:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E10E4606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A6g7CLTK
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-9248b332c86so44701506d6.2
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:52:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798383122; x=1798987922; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
        b=A6g7CLTKMl1qzfWdl9u2fVRUSTK1rLpv5ybMDixEfbG1QOI7Np/HpoR6gwFRNqMCTo
         AWiY4OdDMLJCuMPEvhZglP8RzJUm2a/6lOorxMFkmG46FOntrfr+1tG7bximQdjr03sw
         TXJzPJGql+hbrLyM0bRZu0Limg89nh+s2j4mIM70NNbv6e4CehO8n5Y4r2oBPXJpB6XS
         FgXV6CQSpoTQHVGrBewJ2xmZtmaDe6PlkrsxG4muB08HQzLeFwX+MQO1lrmYPGcFTVUz
         zizMQCXj5DkJwtz4wEjVG4Vfn1wN0NGKQnN4vNIwz6pcA1c2rUJQ82QWYyha3Ea1lxZe
         HICA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798383122; x=1798987922;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=SnukBoyoiFKE3YGTBIzvNZj4e1f/ISFh+wT8yQZMQJc=;
        b=C6DcVXsgXTR8DWac3wFnvGk5sdherl7kFgmg1oMVEbiHKnV/NhFQG+64tDNlgDUh2I
         sBo5kfPpwqhIjfXI8Us8/zuz38qt4XrU1tvOXVKhQpDWu9Dx6HiY4T1DRO4zuG1CqskI
         dwcv3J2CDE5BcCh4xRyPyvbL9MEy48CACEOS9Go0+h44BEUZdLs+UlCQVYJco1l7HSP3
         QoEM9Wd//a6pDsMLBG4vGeHZZkUZiGhyhRp6aI0Z+u9vzVssUKAAHNMcAGNbrbDSr/nX
         Nh4hYaMBdPz6Er2j8ySORyCvxgmPpfgNKDCwIb6wgROfHilKpW32KLCvlHZ6wXyez0qe
         FbKQ==
X-Forwarded-Encrypted: i=1; AL+hErHui9E0/wPEGqsQhvmO0levCAHD91Xl8oEq7iMPRJlheEt76CxGgEHcQtwtLh053D/mdPxxZVEm2k1F1F8=@vger.kernel.org
X-Gm-Message-State: AB4q+uG1kD2NhgwUQrLoB5cicohhoAgeM0bE2h8gyXyUJsWyVek4c5/8
	3dRZepHu5lzwlfG85w5HVLDZtFJAFtJ0FCJWt80mV1m3FcKFsmRHlq7ce8SsSWIg18Xp8A==
X-Gm-Gg: AZFdTZfED5L7nE5fi3285VZU5O7buTyfLBJwF1Tb5cX96BAgMqiNo5xFO28PXegv02H
	kc0VRzqRt/3wG/J0GHGhoQGEQ+WKusSR8RoqkFQvOVcUV7CW0psJUlRCl1pw/xa04z7OtVA62Up
	kHY47fds2FMwznNBCTmm8DxB2MrL0moP/Kp5uoIDfYu/NnuCreOVNxPkg3apFq7Q2RGdjFk7jMX
	HMepEY/FWklCMJzJvBv0/S9u/7Ey5J+Bg5MceZe4Iz9H0/yHWryY6+uZxy8od5ySoq4w/CeJ4NN
	chM6RnuG2CR8PuQil3LoNuDW79G1YjGuIZ91JPNUhfg0rn1HsjXsRZ7OthXK4q0n/GKbS2kRStA
	7YNZ38TuQQ6gsJIPlz9W8VIc8x494pojQW5IXQb8y/EsZdjbybHmV1Rf2ce/FWk+bjL4NP5yzkp
	K3MtLPRAyK4CP0avxyQE02PlwKZ3QCxGAuzQxINdP10OomlQ2FGXlC9OdTxzIVAS9qcu9a1cTMt
	2MnDfn7flpRhkWPkXbDjpuAYcZkSgIfXi7jJjwijUG6HUhDvacU6uls1VqtFhJGgAJcFX068FLW
	pSh6QeRuayPV5MQ+5MovyWOGW6bmAPKHwVPzAjf83t0Cqa6ikCB12v9Ss+lNuEJZ2bgh7fn5lZQ
	JF3ghRqXo6gSimp5jgleuHtkrsVeAXuda4YQHt7LnH3Ga1/8egV4=
X-Received: by 2002:a05:6214:1c4e:b0:924:98f4:da53 with SMTP id 6a1803df08f44-9249fb6d80emr322075856d6.2.1798383122004;
        Sun, 27 Dec 2026 06:52:02 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9247ca269d3sm199071306d6.19.2026.12.27.06.52.01
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 06:52:01 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: [PATCH 5/6] of: unittest: Do not add the files of __symbols__ properties twice
Date: Sun, 27 Dec 2026 09:51:54 -0500
Message-ID: <20261227145155.70808-6-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20261227145155.70808-1-zhangfeionline@gmail.com>
References: <20261227145155.70808-1-zhangfeionline@gmail.com>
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

of_unittest_overlay_high_level() calls __of_add_property() and then
__of_add_property_sysfs() for each property that it copies to
__symbols__. Since commit fab610be30db ("of: Refactor node and property
manipulation function locking") __of_add_property() adds the sysfs file
itself. The second call finds the name taken and creates a second file
for the same property:

  Duplicate name in __symbols__, renamed to "hvac_1#1"

It also overwrites the pointer to the name of the first file, which is
never freed. kmemleak reports 8 such names after the unittest.

Remove the second call.

Fixes: fab610be30db ("of: Refactor node and property manipulation function locking")
Signed-off-by: Pengfei Zhang <zhangfeionline@gmail.com>
---
 drivers/of/unittest.c | 5 -----
 1 file changed, 5 deletions(-)

diff --git a/drivers/of/unittest.c b/drivers/of/unittest.c
index 3435c02db..b552a95fd 100644
--- a/drivers/of/unittest.c
+++ b/drivers/of/unittest.c
@@ -4190,11 +4190,6 @@ static __init void of_unittest_overlay_high_level(void)
 					 prop->name);
 				goto err_unlock;
 			}
-			if (__of_add_property_sysfs(of_symbols, new_prop)) {
-				unittest(0, "unable to add property '%s' in overlay_base node __symbols__ to sysfs",
-					 prop->name);
-				goto err_unlock;
-			}
 		}
 	}
 
-- 
2.47.3

