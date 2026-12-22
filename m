Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797907879;
	b=RzVUHUcpANLWjz+M6RNLimQi/6LG0kOKyK3s1iQQPKF4UZ682YbtoRH5FdYPxYUhZ53V
	 BdPdZkHpiIlu1frEckzPN01e4lPyJNGqkAGHktUkajo8Ci2iuSMoneZ7/GwUv71NT25Xt
	 DN/Wh0PmEYdbggcdcTu1xOQFDSjhhao82we/qk3RE3TefsPVb4lv27U9K81YWtFQglT2I
	 mfuaubkbWv9HTD/BERr9vJMQSa9ZTZllaTcU3zf5sJB+L9qttweRUcGlou7F4QIgCqlrl
	 7mGT7DBJNhPUgEIly/+Suiu/b/YbUITAXKu651bpLdKOVixedSNbB24FX8SoY6sG0nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797907879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
	b=zlg7yIsauKc3NU5w9C817KnWgtzNqGGyHTq2lor/XDiu00WlG8AsymHIhGuzXkldZ4IE
	 1kFc1mmnR0oMkLgeajsysYTFNalfXVMgoaEGj7ndYLiDyBjrS8XrL2Dnf99IP8EpspoIg
	 vE0dpHFGe0orbW1an3JsDmjl0HtGem3NoIh1YxMwxpl5b59sArVydehZY9l/ZRGTNzFr4
	 P139cbGmUmGtTtmSxdZiQPfblv5QD1mOc7ZGkiffeIc6Yqal5cbZ8d7saFcg3QQYRNTJY
	 wIYoKc0YtC2NMTCHL5V4urHshByY5CxLQnDMAtQsCTZgDMGNgLuZLV57iAFxAPYwvZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfQ4pIlH;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0EE85606A333
	for <linux-kernel@vger.kernel.org>; Tue, 22 Dec 2026 02:51:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0EE85606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TfQ4pIlH
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b501791bb5so128237a91.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797907878; x=1798512678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=TfQ4pIlHkd6xYIfmUt93m0Q1OAM0PpzqzF0sT7MUUEo99CRymXDjamNzr45FBHu/lW
         Rh7iWJT5n9WCaQ/nJYIra5LvgBvUlHBSAQsYd4LIc0xVgul79LG32xhaOaOV5cJL1IzZ
         W4txEWKboOTzW7saNx5pof+GBh+bu2mFs96ZK9l5E9i5BVvm9Zn7oClvbjfa4TmBrL/7
         B8zQMj/SzBGJ3eeR7+iAKzoHKdpGsXGSQHGKRG6qSAoN/OY3yS7VRQusJbaNnNJqKtfD
         0/LWr90xvUK+9+OgnuOaoZofp9Rn2ASfGmYtjus1nFjBzwAjRt0DcM1KjYR990RmbYPH
         Azrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797907878; x=1798512678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lcaUg6Skf+RPnkSF37SPDsSPHjPH39HxjAuXM053nUc=;
        b=IQSgj9GXf7RzV3jIsqUUGlytZHg6+FumJbJqtTUNm3tQWjRzkx7+qpPZSdSx2pZZyK
         UVpHjmsWsjuywIhex1vEznRAInF/bD+h9EC/LZyM4lnbSQ5Hj7hVWRlw76pZ6MPJJgUW
         2iYl+8b6R0J4r2g7it4CgWbJYuEg6UhlIy7hlHbAHiLuIxgpKpXHClSeOShhXb6tqYNW
         VAjOJsCitbMlnKCa2w4FW37E9lQqWmNWbndTEKVPE5UERlq0ebyagPTCeu5/HzEuQebr
         JktoRJylvY0alOINGkF7kQ5PBd/O3Qg5SpVysP+1SC34dFKjsqUteJnjv3vXvc+RlnYP
         bLJA==
X-Gm-Message-State: AB4q+uFqdfDYcqEC1QX6njHfKJeTEPz3I/EWP7sJwQ0gGuO/misH993U
	1nD4M2FZNwxkWwyB4ZUFfwPTp6YUBBpATDdRR+EvB4Tyicw9xZsSKyr7
X-Gm-Gg: AZFdTZeGUP34P/KelE26vm7sxRyPu0dIT4JGL4bzIF5WeOnpIPhn9lrWjy3Tg9kb87d
	AtoALzApcmFdgmnsgMkwdIdlgpVISrP2i3V890DsspgXE/5P6P1VPblyWspZpnhtvW4/HPtsufU
	3XsdKexuaPiovnO5ONAxEgNENUsQbxqtXtfm0JefYWtCC8U5MwpLac0hZLm7jMaLv3m8IbOx46d
	DJ9cq43Kjsoi2cumr7PscfzERRWokoCTRBNYWiTC0jdsihWh7DmQkUroWszUjociI27MreJV4jc
	xIvXgBQzMiLAj9z/0P5IMIfesZsDquEtQFZ2hhaxFmIBaV8Y/llrpHH3eUkJRjCICDlTH6FpvGD
	nLLiNdVoCAH3KfWEezIR5Vd1Z5e7mA35WN0rDhgpSgWSwdwmsol/m+BQim6dOLCpjbS74YsJVL4
	vL/kouzzIUjrJ2fCp0yjWDfCeqvhU9mATEDNCKAHXC5/b3OZdFy6HK7WWOP0SiNxq8VdYU5BnZK
	pFzoizfR9bBdR4Y5RVadgQG3P4KnTrYsQsGYa4koLNAPj+pDe/MhKgJKh03HHKpaPERa69CdpCp
	N0yiib2UVbNAqOW/TtOfo7OAya/Y/gykQSKbjDiej3vdomrIOV02S5ksXehg0ksL6dMdgmSXgGV
	th2gcLCE=
X-Received: by 2002:a17:90b:3b46:b0:3b4:f648:c41a with SMTP id 98e67ed59e1d1-3bbbb7e3741mr619375a91.46.1797907878165;
        Mon, 21 Dec 2026 18:51:18 -0800 (PST)
Received: from HFGF46V04Q.bytedance.net ([203.208.189.14])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626d04dsm7006605b3a.37.2026.12.21.18.51.12
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 21 Dec 2026 18:51:17 -0800 (PST)
From: Lian Wang <lianux.mm@gmail.com>
To: linux-mm@kvack.org
Cc: linux-kernel@vger.kernel.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Chris Li <chrisl@kernel.org>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	Kairui Song <kasong@tencent.com>,
	Jihan LIN <linjh22s@gmail.com>,
	Kunwu Chan <kunwu.chan@linux.dev>,
	Kees Cook <kees@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	linux-hardening@vger.kernel.org
Subject: [PATCH v6 02/15] mm/swap: clean up hibernation error handling
Date: Tue, 22 Dec 2026 10:50:42 +0800
Message-ID: <20261222102026.16f384397572-3-lianux.mm@gmail.com>
In-Reply-To: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
References: <20261222102026.16f384397572-1-lianux.mm@gmail.com>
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
Content-Transfer-Encoding: 7bit

From: Kairui Song <kasong@tencent.com>

Restructure the error paths in pin_hibernation_swap_type() using a
goto unlock pattern to avoid repeated spin_unlock() calls and simplify
the return flow. Also simplify unpin_hibernation_swap_type() by
making the si NULL check inline, and clean up find_first_swap() to
avoid an early return inside the loop.

No functional change.

Signed-off-by: Kairui Song <kasong@tencent.com>
Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>
Signed-off-by: Lian Wang <lianux.mm@gmail.com>
Acked-by: Chris Li <chrisl@kernel.org>
---
 mm/swapfile.c | 39 +++++++++++++++++----------------------
 1 file changed, 17 insertions(+), 22 deletions(-)

diff --git a/mm/swapfile.c b/mm/swapfile.c
index 6139f90d481f..940ec5e4ef9a 100644
--- a/mm/swapfile.c
+++ b/mm/swapfile.c
@@ -2332,21 +2332,18 @@ static int __find_hibernation_swap_type(dev_t device, sector_t offset)
  */
 int pin_hibernation_swap_type(dev_t device, sector_t offset)
 {
-	int type;
+	int ret;
 	struct swap_info_struct *si;
 
 	spin_lock(&swap_lock);
+	ret = __find_hibernation_swap_type(device, offset);
+	if (ret < 0)
+		goto unlock;
 
-	type = __find_hibernation_swap_type(device, offset);
-	if (type < 0) {
-		spin_unlock(&swap_lock);
-		return type;
-	}
-
-	si = swap_type_to_info(type);
+	si = swap_type_to_info(ret);
 	if (WARN_ON_ONCE(!si)) {
-		spin_unlock(&swap_lock);
-		return -ENODEV;
+		ret = -ENODEV;
+		goto unlock;
 	}
 
 	/*
@@ -2355,14 +2352,15 @@ int pin_hibernation_swap_type(dev_t device, sector_t offset)
 	 * the same session.
 	 */
 	if (WARN_ON_ONCE(si->flags & SWP_HIBERNATION)) {
-		spin_unlock(&swap_lock);
-		return -EBUSY;
+		ret = -EBUSY;
+		goto unlock;
 	}
 
 	si->flags |= SWP_HIBERNATION;
 
+unlock:
 	spin_unlock(&swap_lock);
-	return type;
+	return ret;
 }
 
 /**
@@ -2442,11 +2440,8 @@ void unpin_hibernation_swap_type(int type)
 
 	spin_lock(&swap_lock);
 	si = swap_type_to_info(type);
-	if (!si) {
-		spin_unlock(&swap_lock);
-		return;
-	}
-	si->flags &= ~SWP_HIBERNATION;
+	if (si)
+		si->flags &= ~SWP_HIBERNATION;
 	spin_unlock(&swap_lock);
 }
 
@@ -2481,7 +2476,7 @@ int find_hibernation_swap_type(dev_t device, sector_t offset)
 
 int find_first_swap(dev_t *device)
 {
-	int type;
+	int type, ret = -ENODEV;
 
 	spin_lock(&swap_lock);
 	for (type = 0; type < nr_swapfiles; type++) {
@@ -2490,11 +2485,11 @@ int find_first_swap(dev_t *device)
 		if (!(sis->flags & SWP_WRITEOK))
 			continue;
 		*device = sis->bdev->bd_dev;
-		spin_unlock(&swap_lock);
-		return type;
+		ret = type;
+		break;
 	}
 	spin_unlock(&swap_lock);
-	return -ENODEV;
+	return ret;
 }
 
 /*

