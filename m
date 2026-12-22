Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797920875;
	b=Fs/DgVJsZ6atigD+L0jesNKa5vjxMoPOhTFu/zSYD82J/C62lO0LJsh26XswpipmpaFD
	 lKSexR6zjXlrRcjgjT0cPWlA7Lqsllbpv8R6QADEVeq3yLePa/TPVO/Ds+XEccH5UeZBq
	 QrQhQZ0TtsofSKqweOjobWiELffcrBf2IllAnF5tSx0Z3VnQDGYeV0QCCTQ2602B/7FSL
	 sGfhLOWpsLlaFTaFYYkr0LkfUzONuar8Oxt0TYubvPzR4+y1F3mZEy4LOza593iAdB8NU
	 Ggw+poUnDwqpkA1CNrmXruZzi0vreUu0DedCamH1GaTczTDkxnmitK9saf8WQljLH0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797920875;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
	b=O/jHfxv12UbssuLzcmlnZQHAqGLRHkawfu3zYDbCE4ju/7vPSE78nLPr6g0HcEE5Bh4Y
	 QL20Jdc8/E+JHv0YR3urEUtJFHjehbV4fpPLH/RCZRmpcHMbBQmtTsZWDOlIaz2oydPdS
	 wulltsLZQ5Mp11dgVjIyCdeIrN5VDJbO6pBS2aiT3VHP5IExwPi8/qW2rsYvKQLelKpnl
	 OdJKW/4Bl86GD+bshapC07yB+kiRlLL1L8eGn1nTirNO7Su0TH/csFLq6x3blg/GaBgBB
	 2tSE0cpuShhiwrWEbO56V3rX9BFzWaArlW2FEhDabpuGxw2c54wQY2BNyVtXXqyNpEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01CFD606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 06:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01CFD606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xKG4Qagk
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-681dc3c31ddso574526d50.0
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 22:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797920873; x=1798525673; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=xKG4Qagk3hSy+cDJFr6DHVeuvUodvmMktmvNFDcHBS9hA/D9DLN0u89Wn+DXv2KuIJ
         dvF7BjKp76k0azp7x1FI5aNRGoj8uKKCb8C8F1Urp1sZEGfrLEXu3aKCZrnKLQMM1e9B
         AaGyhhkHVuOcDOCpHKYTORe56O9/2Z+GtBl343+1kNc1adeCbrcKSH8Kitg6oUY9c2qv
         aXk0+oT5Uc8/5qWZxZeaypwtmW++LEDnz5eD46ABKsrAGYVSxLRU1jZUItjQ9O6z7oV0
         Jn4Yn6Cs3HYBsiSA5zuy0QC5OXCeWgDhZ+c5B24gDRkodZao9If+N/HlJl3gAVN4Oxef
         87uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797920873; x=1798525673;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kLMweJsEkZBhNrgWxvJerJ/MFMBXqc9siDIuaF1lWGc=;
        b=X617HVpHRdoFyjJ/Yx59jiuvQVFReUeH4rlN9rFRiwiOzmFqk/UPJuOypROZR6YhL3
         zZCBOzwIs/SAHJezNizcq84CRILe6oDzGUnDfc7XCoVx1DwEvLSGlb5ubv/H3JS1wiD7
         z7T3uVYlDLgDfoyy3wsECL+HGVcjr7uJDyWGRZFYX/tuafT4H0s9IQ96+NOzwUHGgfl3
         tp8d5YrUEgkfjkTrKk2gWpnCIBrprQzPOVyaBsOyzKWKQU72sHY6oaiO2fRuPUzHySE/
         y+rMPU+zdOAsMDf25AFN+N5LdbCpJQ8KHGoNIV8meN9Q/ATxfOqpIGyVLvXQ1WARoWOt
         hz0Q==
X-Forwarded-Encrypted: i=1; AL+hErGv/VF5GQlElRuJEnHFJtzLeOF6PujCUsU8mMUAka7Bh2qyya5kWJDJuRL4bxUbjwxJXafMpW2fvXB2dPc=@vger.kernel.org
X-Gm-Message-State: AB4q+uEIdNTr5nAPLKXWn4O2lncfbfQRSpoKky8meftCnn2cmZ+N3I0N
	g+sO6a3ezVRthp3T4QSTCxAjm8i9a+FTF+dEJFISfzJ8HjRc74jKEGP8uDatcw==
X-Gm-Gg: AZFdTZccusn8ykQxSYrgOPNQHNMnZLbepfRvktUcv36XplDKh89uOHvkKfABpDQURsj
	+jQSM6bQUXXY89hF/uKK5iML8ByUZ7m/V/xuBRXD4dt5pVIhS6YsOgpVOzf+TiCHlW7tb+BGTKO
	MzOV73+cR379T7gH+HTm4sdfWX6x4xJ3SYGI+X6HIhjXnNWU4bmIYMSq8QUrruZlUCY0hc/MIUS
	pArPBLYLZ4hM9MzNYhebFYOWmPzDCNpJnp9pJ8zsCH4j7u4dWX7Uuc960ELWGTGFRiYjbao6zp6
	bUiTkyWjdqCsrpAZ/6swezjuuwoQsv3mxBEgysAplZEaN3BT0fklvGDSFOmlx0N3AWJOrhaZfmC
	s5V67eHO1QWgr0xmafGPD7Z//dZv3C6TOHbO4zNsM3xEMIlAtbnptFQ/q+TOKlu/6MIqyEJsecF
	wTVpS22SeA/srzGBlBxzGks3r92Fc/tzRYSulATds1jQK4Vl+eWauDJpyRnrWVSuNRHWtLtsSW1
	VvRNuwitPCCq4ypPBA0yBqqkdK/yzw2xSx8L2kqBpVbSSp7BH19xZRCpGL4BFM4OA0a/Ln2tr+z
	fasT22/p29bTh6zgNE4ipZGN2TMh2R8XFQOH80ZonJYkgvs9gYe72qXf
X-Received: by 2002:a05:690e:b87:b0:680:175b:5f15 with SMTP id 956f58d0204a3-6820e9a383fmr429329d50.4.1797920872905;
        Mon, 21 Dec 2026 22:27:52 -0800 (PST)
Received: from jdoh-CompSec.. ([141.223.124.60])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94be5desm3760322d50.10.2026.12.21.22.27.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:27:51 -0800 (PST)
From: Junwoong Doh <jdoh.kernel@gmail.com>
To: Ilya Dryomov <idryomov@gmail.com>,
	Alex Markuze <amarkuze@redhat.com>,
	Xiubo Li <xiubo.li@clyso.com>,
	Viacheslav Dubeyko <slava@dubeyko.com>
Cc: Jeff Layton <jlayton@kernel.org>,
	ceph-devel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Junwoong Doh <jdoh.kernel@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH] ceph: fix inode refcount leak in queue_realm_cap_snaps()
Date: Tue, 22 Dec 2026 15:27:29 +0900
Message-Id: <20261222062729.1905662-1-jdoh.kernel@gmail.com>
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

queue_realm_cap_snaps() walks realm->inodes_with_caps and takes a reference
to each inode with igrab(). That reference is kept in lastinode and dropped
only on the next iteration or after the loop. However, if the capsnap
allocation fails, the function returns from inside the loop without
dropping it, so the inode stays pinned and can never be evicted.

Fix this by adding iput(lastinode) to the early return path taken when the
capsnap allocation fails.

Cc: stable@vger.kernel.org
Fixes: 1ab36c9dfa01 ("ceph: allocate capsnap memory outside of ceph_queue_cap_snap()")
Signed-off-by: Junwoong Doh <jdoh.kernel@gmail.com>
---
 fs/ceph/snap.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/fs/ceph/snap.c b/fs/ceph/snap.c
index 895968ab6a1f..177efb218075 100644
--- a/fs/ceph/snap.c
+++ b/fs/ceph/snap.c
@@ -749,6 +749,7 @@ static void queue_realm_cap_snaps(struct ceph_mds_client *mdsc,
 				pr_err_client(cl,
 					"ENOMEM allocating ceph_cap_snap on %p\n",
 					inode);
+				iput(lastinode);
 				return;
 			}
 		}
-- 
2.34.1

