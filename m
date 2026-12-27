Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798363872;
	b=DOAypgPFfLrwZFex2Q6vAe4aSgMrHN7g4M+xZmF8uuZ1kmE8OLDuFJ04/bo2NLWwjvTv
	 1dsBZ8+Kgwmo8FnMIs8NiCXBn2uCu9npQzG7Q9RTEFSkciKNlVGnN1aih5GbB5e4OBZVA
	 GJ64IVpZSV2pMuLTMWGFsUsCvyuK5wVRKthEK3o2pumV2qb+aF527Qot0O7tsx49ffCiF
	 QEqzzjqaTuuXSNxVMuqUp99C+wtKB3L3JYEyqtCkkCw2dh+1atK3OLW9UUW+tk+DrxlSO
	 QtWzud9kqkIHXWUeHcVdcCgnFQZ0S1IleJ4jqLjvRahVoWG60wG3PhZlTKzZRkUTuFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798363872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
	b=f0t3ONY1ZynvrLG+WBIcYyrbaZLJJ2baWuONgl3akXY8Ex+AA5O5rp+/gnwVQEKHPiQe
	 VN7q7pnxqMXkbC6VHyzNhDQXEYfGDfeR+6rRkZRxEH1SUAwa0SDn8+63t+iNwC2XY6Dln
	 B24fBHgHSTyqxxFrYyBBrTJW7+snouwlCsJL2tfnLAfVtsXGMHTGKLEZVz1oTXXi7f6w8
	 MN9zs4dS4WDBeZI7SFASrBWIBqiC/C+Z87C5M+qPuuVZCNHGQxsCFtK84rVC0fO86HTMf
	 Z+FVG4g3ebzCivH7fvA808BXd0cTZtAJpW2hQma/B8OTwssOawNezZ9EHq5snqOB4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edM9m5sz;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 118A6606A31F
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:31:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 118A6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=edM9m5sz
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f715bcb8fcso26743775ad.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 01:31:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798363871; x=1798968671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
        b=edM9m5szTFE0S1OniV3vrKbkxSnWmgNzR0TO5Du/8onSFLrV0io9c0GTZ7r/9ygiEl
         GP1Bb1bsJzsVLeavUOGDLUetc1cYIQ3DT/xnv4GpsnHcwJwwrp05bWUTFDu9VvNmZjNq
         kHA7R/B51q3Wtdv2i8gyENR2GlcDThIYBUWxPZVuClLiHRDqenxPclrWdR9QnN/f2+G3
         VHHuD2NDUKV0EsqtQhgYftNXNaloK5M8SR++E7MQqZoZ8dtuR5cqtrL37bU229jkAlrS
         hfuZXKipCmeuayaiQ41oXP0c7SNQB3+75ffw3jTzvm5Iqk3y1ADRZss40xFBNHxvrRIS
         aFaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798363871; x=1798968671;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RmbmxhB87Q9YPe0bg2+pOjwpNZZz5XOzARAeuCXefTk=;
        b=WTVBsPW8Gshj+UDNEeDn+kFApopwGybNCn6h/Vcgmi/cop3k45BXLO/1fURkRDyQT4
         3HvEU1t387etxuQpPcUtyzlXw0kc0T7UbEJzJzKR/gf4NSZJL7rJR4g3euk8Ilclg8FF
         lBqEXkuoiYjhiorV6iNOBlM7qTFoZANQ2jL8L+pI1B5KCVvfCJl0sDJl4DxQH4ZN3KP1
         wTppjEXjx3FY/wnD3MKo+SE+lsOjd0H7xijhwVgzClLaQsWGdgFJnknj90bwR/TBGcR7
         aet+1YCjQ46YST3MHRFmb067iQUy3wL6SJ5BP1892E+frQC+nr2qF3Fhjr46Kpw79qtU
         b5CQ==
X-Forwarded-Encrypted: i=1; AL+hErHE5tcm80VK1yRCEhVmZoJorF/HskjClDklH+YbvlmbNMvCBNgoTDPfY/M2z60k1XSyHuNqB0w2oOz9dYs=@vger.kernel.org
X-Gm-Message-State: AB4q+uHoOx/tUVQdibS/DUxlBu4ja1qra54UP8gArEQj9bouaLYDaf7W
	bflQDDDxIowbzPvgt2NzImcntv4DfDhVFzPMQ5UIGVoQjRE2PVLqVjY0
X-Gm-Gg: AZFdTZfjdMnddGIDGqPYwd4y8d8Vtg+r3SusSmmeeER1TqbOKccON+Y1LBfIKayysEH
	YcTohAKh/1GODELZ3IJK/SUtqxXpkNkvFDzFAS/VmKji9dx8NBS+NMx1Xx68ZZZQEpeteDPh7E+
	PGfg5lrypT6tIWt8ElCqER36vhn+yIDtye6TNFFQr5Y7nIxTJ7XWRXOFgJ0G0aq3ifpZV0LXG1/
	VxI8+zhM5bxkD4Jis3k4ywtWkq4DHehbjfOvvTYckDHvcNAP+co8/T61/Fc8OSrST5+MFcB99iN
	wo5RCe1YrVR4sTPKEo5J0eeN/IIxCT9vdHSsMJTmZws8zoFODo+yS/fwSOcU6S0264KTRHEq8Lv
	ulVjbEiNkEJACVX8ukWiHNTjkQSOX3DY90WiiP9H1ScuArrowNkPwHdzD/VMWDuV22j/SIPN8Nm
	6K93XL2XiqXGdZFLV0LAsS4MlQjAgfCFBMP6Kqi3TJA1iK2eEaOVg+ylz0Mi+glrQRn8pQRNOaP
	OwlS+hzSiLH2TWdPq3/7nEd0FQpOKYOYZV2C0+NPx8J7wLLudsFDQTVS6LCrvsEH1RAmF/qK9/D
	TgRWahkDMagteC6rlqOBmkBzH4Xt4In9LgpopQxrEI/PtZd5VWa8PcijVg==
X-Received: by 2002:a17:90b:3f46:b0:3bc:876c:900d with SMTP id 98e67ed59e1d1-3bc876c909cmr254117a91.52.1798363871085;
        Sun, 27 Dec 2026 01:31:11 -0800 (PST)
Received: from [192.168.1.199] ([129.225.209.75])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b0932a87sm40780202a91.16.2026.12.27.01.31.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 01:31:10 -0800 (PST)
From: Taiqi Ding <yinshibai114@gmail.com>
To: Johannes Berg <johannes@sipsolutions.net>
Cc: linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org, syzbot+67f1c9765dc89db0c95a@syzkaller.appspotmail.com
Subject: [PATCH] wifi: cfg80211: handle NULL netdev in NETDEV_ASSIGN
 tracepoint
Date: Sun, 27 Dec 2026 17:30:56 +0800
Message-ID: <179836385615.17524.3116646410491516630@gmail.com>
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

Commit 9c4f83092775 ("wifi: cfg80211: pass net_device to
.set_monitor_channel") added a net_device parameter and NETDEV_ASSIGN
to TRACE_EVENT(rdev_set_monitor_channel).

However, nl80211_set_wiphy() calls __nl80211_set_channel() with a NULL
net_device when configuring a monitor channel by wiphy index only,
leading to cfg80211_set_monitor_channel() invoking
trace_rdev_set_monitor_channel() with netdev == NULL. NETDEV_ASSIGN
unconditionally dereferences netdev->name and netdev->ifindex, causing
a NULL-pointer dereference whenever the tracepoint is enabled.

Guard NETDEV_ASSIGN with !IS_ERR_OR_NULL(netdev), matching WDEV_ASSIGN,
and clear name and ifindex otherwise.

Fixes: 9c4f83092775 ("wifi: cfg80211: pass net_device to .set_monitor_channel")
Reported-by: syzbot+67f1c9765dc89db0c95a@syzkaller.appspotmail.com
Closes: https://lore.kernel.org/all/05ddf2a3-695e-4a13-8959-83ef0e0502b4@mail.kernel.org/T/
Signed-off-by: Taiqi Ding <yinshibai114@gmail.com>
---
AI assistance: Antigravity/Gemini assisted with root-cause analysis,
reproducing the NULL-pointer dereference in QEMU x86_64 with
mac80211_hwsim and tracefs enabled using the syzbot C reproducer,
writing the fix and changelog, and verifying the patch before and
after the change.

 net/wireless/trace.h | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/net/wireless/trace.h b/net/wireless/trace.h
index 31000ffeb..46b838246 100644
--- a/net/wireless/trace.h
+++ b/net/wireless/trace.h
@@ -39,10 +39,15 @@
 
 #define NETDEV_ENTRY	__array(char, name, IFNAMSIZ) \
 			__field(int, ifindex)
-#define NETDEV_ASSIGN					       \
-	do {						       \
-		memcpy(__entry->name, netdev->name, IFNAMSIZ); \
-		(__entry->ifindex) = (netdev->ifindex);	       \
+#define NETDEV_ASSIGN						\
+	do {							\
+		if (!IS_ERR_OR_NULL(netdev)) {			\
+			memcpy(__entry->name, netdev->name, IFNAMSIZ); \
+			(__entry->ifindex) = (netdev->ifindex);	\
+		} else {					\
+			memset(__entry->name, 0, IFNAMSIZ);	\
+			(__entry->ifindex) = 0;			\
+		}						\
 	} while (0)
 #define NETDEV_PR_FMT	"netdev:%s(%d)"
 #define NETDEV_PR_ARG	__entry->name, __entry->ifindex

base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
-- 
2.47.3

