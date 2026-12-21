Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876076;
	b=UEYrCM8JgjCdSfmP8KQWdWCexl5HvkK4VxreQ6qNWOJN5h9i63XzHNkQl50O0QtW4sMy
	 JaKzWgZY4nVKy+lhraLZ0/vF6AQJN0QENkc3mKAAxJ5WTGLD6Icnh/5ThsMK5zn9rG/VI
	 zQeIgq6rF7tydVMjYoCqXRajKsTBgrMiz0/VIYWEUyYBPKD1gyE9rAJR+rj23f+R1yRie
	 Y1iVkPNY8ypsQ/QNICARVAs3mVe2XzIFTi3Ho43YhQ4P8Mgt1AGmX5vy1JOy+8DLPFjXW
	 snumzqYhT6yVKtC44i3nWcuIi7BeYae3vztRTJpKq90rplnxLxhhcdwe7ekvqvQVGlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876076;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
	b=FIMrOwyiKPLavyjegJaYzjvKb/F7ZTWjM5CSHA55JetYIGlKDAUIePeycaeWs1Ugz/KC
	 WqjNfMA7CnSd/NiUUJR3kELap54hkMpSMXA6E45lhbcDluvHi7P56TYCvwhN42ZvKUG83
	 dfOPiHjo58i4jBGn3R7g2qbVW8l4tsXi2/C4JUjZ/BSpzkyY7I5NE3/s1wl8fwsvX2Kma
	 7HMahZnZ6x/4BabvZmWxEa1X6a3hngNvDBMQ9drlUpPHNzpa9+0TQEB/tbxsjyZbDO7PW
	 mDxhVDPhlalkJAWx3UtAJJcrlJXapl2Y083Rk8TSQmFH7SOLA0tKRbZ7ISierHr/tww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03KDja7f;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9A5C6079617
	for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 18:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9A5C6079617
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=03KDja7f
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1aefd1bf74aso446524c88.1
        for <linux-kernel@vger.kernel.org>; Mon, 21 Dec 2026 10:01:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876075; x=1798480875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
        b=03KDja7fcm32Lz8nAFsY1fVNHDJ8VrnovzLwy1Ht9ecJ0Sq3d3IqniQa9Jbl0+ZJQu
         TvbxglxfNDzIhVA+bUNBuVSa8dYUXhAZIfctDnog1qpo2HBZO3NBNa4aYbNbQdcv7F5j
         HFkkHOYTdZ1xcHADt9MKoZdrGAYM2+FbibkVjLu+F8c56up0gubwQi771bzijew+LbaQ
         iXXnyguYqWExnXgapOF1/mEwXpbTVVWgKLC/2rKHnoOUYwIrWW8nVl+CCzSFmnRjEQKf
         3e0hoWTzDl6CXBO194xm5bGk59nceBCsiOjS4sctRC0S2hIRpxJUxoeiP9m6hqL9Fcz9
         EkDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876075; x=1798480875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vxjk95/K+i5qWbZ3RR2tny0Ted3bhSvu10Tv2GyWIwY=;
        b=ZpzE3DCMDx7rAa9IXyaAfl/F/AaddLKZxv5TWbQVU624BqC+RxR4ifmJCvn23rUhyc
         5nuiQaW2LtbqupznNyUVerXWq/2Q+ecl2qnW7Gy+ZcPcmsJnZfVhDE1y8rvh0eSmiUfc
         Wcfc4WeFLaGYUjhwpIdKOOTTpa/1yu7AperZF5ALtoRT/0H+K6TjQ/TMz0kiFHmngHph
         bQR8Ybd/PdgfMEqGQqHvZ9OVg0d5Qtglz+OaFdDmWc8fM0XvqiIWthWj+NdyqtoycPlx
         O5rPG08ao2HEFZyLqgUVf0vU34H2yGOsFkjov+de9QwQbDQzUrv50BQ2ArqzzJW6VW6b
         SegQ==
X-Forwarded-Encrypted: i=1; AL+hErH/WOyihtuht71nerRuWz9TlaYXta8zmKyY8dK0wDqg4eLAq782j5Xw77ULWQy032lBbOZwUrmgu+FoXA8=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmjkawNDa6lRhQaXya2dBl013DpFB9UmezwtSbMXIQ7sMFuI32
	Bhoi4JpF224rLDwFV6gN2tt+KuWmqONusW8npQv7AjEM0t/wVQt83HV+
X-Gm-Gg: AZFdTZfPZt4DtWH49Yk8i1vWOvEKNJGQDL9Rr1aT802UCOOytrpIDjSvofm41fNp7D7
	Iysrlyn846S+ilyBEr0fJBJ/uzO7bQX4hiOqRGVWD+jg++yHWtSh4jdGSGQH/Kwi1aOFz5xb1aL
	byS1e9Eq3oSgDpPgZ2FeNolei61IWGQmkjYVFC2l8H/nyYLs9mmGN4kxD727pJZ8+h5RFFi2FRd
	hyEGiayfclG5u0HXYMlJuthYsosqfZEbva8B1sKhc1TDP3J00nVI1xwh5KkoypX+qzhhb2Z/gpE
	5o0j+/UUcyYALhBekblKyGns1YBJrVf7YDR3nh8u1DvnSduB2kZKvVW5r1NkoSZtOJ8WBZEvKYt
	N2Gmk2D5Xh9UqCt7jIMeTBTSc2gOLOjUCls9EUfgwLcBCURwphRYDSZohLyaL9LIFTPajSrcyqW
	/v+wSgZ110RCXS8VsQkX4TBZn0j19kj7nfmb2SgiTB64ckSlWE/sL2mZ5J/QrHMouXPaLtrZEtw
	BC40tIXpM1wK82Ox6UO9C3FcD2/C+tCNG5IYXqQD1TdPBPrWKxjX9fkkcRKAc4qLWaJ22mdGooJ
	WWvKu55BV5NM00x6dsP6eNF4ZSuhmg==
X-Received: by 2002:a05:7023:e4b:20b0:1c4:8bae:3c88 with SMTP id a92af1059eb24-1c8b5463ab3mr666970c88.4.1797876074468;
        Mon, 21 Dec 2026 10:01:14 -0800 (PST)
Received: from eldorado ([2600:8802:b00:1f88::287])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c153320c87sm27093253c88.0.2026.12.21.10.01.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:01:13 -0800 (PST)
From: Florian Fainelli <f.fainelli@gmail.com>
To: linux-mips@vger.kernel.org
Cc: Florian Fainelli <f.fainelli@gmail.com>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Jan Kara <jack@suse.cz>,
	Christian Brauner <brauner@kernel.org>,
	linux-kernel@vger.kernel.org (open list),
	kaloz@openwrt.org,
	=?UTF-8?q?Philippe=20Mathieu-Daud=C3=A9?= <philmd@mailo.com>
Subject: [PATCH v2 0/3] MIPS: More generic headers conversions
Date: Mon, 21 Dec 2026 10:00:56 -0800
Message-ID: <20261221180103.2650564-1-f.fainelli@gmail.com>
X-Mailer: git-send-email 2.53.0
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

This patch series does additional generic headers conversions for
MIPS: module.h compat.h and compat-signal.h.

Changes in v2:

- added missing Signed-off-by for all patches
- added Philippe's Reviewed-by to patch #1

Florian Fainelli (3):
  MIPS: Use the generic ELF definitions in asm/module.h
  MIPS: Use the generic compat signal set definitions
  MIPS: Use the generic compat signal set helpers directly

 arch/mips/include/asm/compat-signal.h | 29 ---------------------------
 arch/mips/include/asm/compat.h        |  4 ----
 arch/mips/include/asm/module.h        | 19 +-----------------
 arch/mips/kernel/linux32.c            |  1 -
 arch/mips/kernel/signal32.c           |  4 ++--
 arch/mips/kernel/signal_n32.c         |  5 ++---
 arch/mips/kernel/signal_o32.c         | 10 ++++-----
 7 files changed, 10 insertions(+), 62 deletions(-)
 delete mode 100644 arch/mips/include/asm/compat-signal.h

-- 
2.53.0

