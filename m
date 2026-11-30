Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796025184;
	b=yN0cHNAflQ8X+SCktYy8Nom7YbQMIDCSOfFhuV+LLGfkRal2iHm8sSH7SdIZDhcSWDll
	 qerLNgAbdnYesGV4HIwK1A7K7tdElojhSJrVnnRrJMk8h2vGtdHlxOOc0b156a/ten0zQ
	 S9N9FUyGJP8zLn8COAog3+J96wPwi4Z63LXsOwPKFb+LHcNoZ2fP3joMw7BCDyf5gckSR
	 kelwgxjxJXB/bQrs7h4cqIkFP29BIqhKa7GJ5Bx4tgd85WMd93jt+pxTNRSr7pvT0trKN
	 8sc+vwcLKtjA6KeeR5r5qc1evltsgfgFWZZxbYUQKdx+odIjziYARgGfNBVAXFHKcwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796025184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
	b=D7J0L8EPWDwwXuLtJ4sE19SRks45k/Dk+7MBO5ENQQ764vwKrimdUG7ReKZfpH/aEyJK
	 jUI3NZAGW49WK7Q/WSty89HRcYg+eggRwhv9Zw+L28Bhzt8em9JLaIPVRpJznaKgulbEF
	 3a5T5qDvLCeIKZRtIk8wypDgrMLCSOXbtw7UWLhT+pLdijQ+Qw4RtItqMYE/vDLU/2NzE
	 7DBlNY73y3JCW1GLIIFYYXUuaEVJO3p+5MeVw6mzHS37gruSUwkJR7LULMm2bfz57Ig4D
	 SWqFSgqoJEcQludTZausBKIEz5DAfyghGfNxMkIH3mtiCvvADP0h9jWFK2lUesbVZlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2KEEcx;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 685F7606A32F
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 07:53:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 685F7606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jF2KEEcx
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3ae6b4c669fso8446649a91.0
        for <linux-kernel@vger.kernel.org>; Sun, 29 Nov 2026 23:53:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796025183; x=1796629983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
        b=jF2KEEcxSKFtIU72V7UCshjuMW9chE3Xwebmk/FrKDcvZ4JWrsnvrHCHkbLtey0YxU
         70bFVuG2lnftS9v05/ouX7X6memhXL8PsNuhKnfNGPUd3XS7PG/VfuZpeDxnO5pBF9WS
         zFWDldeLhV/kfOPUoUphm3+me6nK3Ob+W4JKiDbZqLLrBsmqwGll7TUFMf3SpiarhTFr
         B5ChMvjafaAeJuyV5GjwxM4Mxypxc8NuLvnakl1STPsxALrsSsLY05mRCCKyNR0ynCJD
         BVU/ThvSL9PUahJAY9AvpYK02pQoxUsDY9D+Bc+I8Drv/6S32U4lZI8z7c5bH1SzqiGu
         Ti4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796025183; x=1796629983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U8Edki60+vr4ET6VnuNAgyU6MyCj6x+OdvbVrLuLYz4=;
        b=hjDsAFaBTtt4ivhwbArlneG0AmuiM0sZYEVsnZB026tqyYCaUlh0aewHW/0+q4Qm+3
         Ygs+fNM/uaZUqftZGTRyP+iADOtl4rQ/Pdh6mwre1/n5jC6NHQHHF/fK9eVMNfwGeJ0l
         MrhTIcnz5zLiDK6FZ3lk0XaMSAdQF1QvJTZH5QAMgM8zb1pWk2aQDHNbrI1IsFWRWdBy
         uaCjnuhrv29ZLYWiZDR+RDD//LbiQ36N3DtY1hgSVwtAkGZafOUBj/f7wWi6DRZx5Kge
         EKSveOtl1yWJpnwlH4ZievBkwv9eWeFRrrOGgrvQtvJKyaWoiOMFQ81GFo1uUQ/0A3If
         UEZQ==
X-Forwarded-Encrypted: i=1; AL+hErGRADnmmWUBueaAdvsiiNV33laRYApPzs5gtss/G/RPJ3qWa+r7QcmUE9vGFVSQJBKp7M7rCfSd/vcaexc=@vger.kernel.org
X-Gm-Message-State: APuU4Z8bll0lBm2FvIvwbr3qKAkR1dqkcX78bfgZy4nSIefZ7WS1ZFTu
	uFuZzNi2GaLOg5n9GXkeswlsoPZaU/M4JJKvs3ChDZ+kpXkE8Z4xbsHj
X-Gm-Gg: AZFdTZcnYffHk8kFz5+1xOUU++XKsyjXOrLoTYLFVI24RMi2dTZ5uvXkJvGGrI8lhjO
	pw7M8gBePiy/iiMPAjgvi21uznxaFYTvM7zg2SYQgiXb2KHQZ3n/KTNihgOMm76WceiLBUQRyo5
	w+jq18XB0f0qBCqu7Ta+ex5D9wLzn8R6SgfhY3OAB0SHPQwe9VCd8PNGz9Ip4T/JmSDnHTpUVtd
	phq2k6Qatl2/E4nzl4DWUfKtOvTFDhkvDbS/m21FQMXC7dBPgx9OnS5DI1LNKUpiLQNncR5Gi5Y
	hr3DNDMXAdUMReY/+PaBgM/kYgrWN9bEVyAtcIti8DjiWtb13N8t+fKdNVS0VSpkRuJHoPOGmrb
	gErP8CEzD4DmrVFD6Z+bJkxEytv8i8Q7r03p5fCjuExa+raEK3IUHi4SGqInl4hdcKu3bQ4wDP6
	b/+KJlLSnLd+KgjsfVzF0zTwps/NaEfVpYqr9opaNtcO9hDkvYxSDP7XrlV1S/m3MseGEjLff7P
	ez4xyTvsjkFvKYmMD+9HzddqKserKpRRH1QyGYzPkOLBXNqn4szUvCvkFGqcLZDVS4Rk1c5zrvG
	4oJVVe8kiFd7F/hOnNev3etIizCH1CqwCvd9Jp9xzmQDObgBkw3kM6dPzprOynHvodkZSqlyc9T
	Zt5XoXbDEORON
X-Received: by 2002:a17:90b:3d4d:b0:3b1:6689:a016 with SMTP id 98e67ed59e1d1-3b41c9082famr22162213a91.16.1796025182769;
        Sun, 29 Nov 2026 23:53:02 -0800 (PST)
Received: from localhost.localdomain ([2001:d08:2217:b3e3:b06a:f264:36d2:5fea])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b40a878d50sm54153698a91.11.2026.11.29.23.53.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 23:53:02 -0800 (PST)
From: Daniel Syauqi <syauqicode@gmail.com>
To: Nathan Chancellor <nathan@kernel.org>,
	Nicolas Schier <nsc@kernel.org>
Cc: linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 1/2] scripts/config: preserve ampersands in string values
Date: Mon, 30 Nov 2026 15:52:48 +0800
Message-ID: <a8f4130ea986dcd8e627962632e83e20032e50d8.1796024119.git.syauqicode@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <cover.1796024119.git.syauqicode@gmail.com>
References: <cover.1796024119.git.syauqicode@gmail.com>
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

Setting CMDLINE to 'a=1&b=2' with --set-str works when the symbol is
absent. When replacing an existing assignment, sed expands the
ampersand to the entire matched line. The command succeeds but writes
a different kernel command line. Embedded quotes from the old value
can also truncate the string on the next olddefconfig.

Escape backslashes and quotes when forming the Kconfig string and
escape backslashes and ampersands when forming the sed replacement.
This lets insertion and replacement write the same value, including
when a backslash precedes an ampersand. Decode the escaped backslashes
when reading the value back with --state.

Fixes: 1f990cf94559 ("kbuild: add generic --set-str option to scripts/config")
Signed-off-by: Daniel Syauqi <syauqicode@gmail.com>
---
 scripts/config | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/scripts/config b/scripts/config
index 32428ea90..ba66b681d 100755
--- a/scripts/config
+++ b/scripts/config
@@ -86,9 +86,10 @@ txt_append() {
 
 txt_subst() {
 	local before="$1"
-	local after="$2"
+	local after="${2//\\/\\\\}"
 	local infile="$3"
 
+	after="${after//&/\\&}"
 	sed -E -i.swp -e "s$SED_DELIM$before$SED_DELIM$after$SED_DELIM" "$infile"
 	SED_EDITED=1
 }
@@ -186,8 +187,9 @@ while [ "$1" != "" ] ; do
 		;;
 
 	--set-str)
-		# sed swallows one level of escaping, so we need double-escaping
-		set_var "${CONFIG_}$ARG" "${CONFIG_}$ARG=\"${1//\"/\\\\\"}\""
+		# Escape backslashes and double quotes in the Kconfig string.
+		value="${1//\\/\\\\}"
+		set_var "${CONFIG_}$ARG" "${CONFIG_}$ARG=\"${value//\"/\\\"}\""
 		shift
 		;;
 
@@ -211,6 +213,7 @@ while [ "$1" != "" ] ; do
 				V="${V/#\"/}"
 				V="${V/%\"/}"
 				V="${V//\\\"/\"}"
+				V="${V//\\\\/\\}"
 				echo "${V}"
 			fi
 		fi
