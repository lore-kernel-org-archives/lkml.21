Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797084378;
	b=xiqcfung5BYC6BE5PjqkUc73ivi30zM9WiM5GiKON3PPK05Zqig12Xkc8CwzG3MqcSzs
	 ZVyXH9EsTWPd+ysYd7ili+VTNov4uRn5/sVAOimeix2p1X+ExncJwzDYearAIDZgZ0Vuo
	 kAilh5DRIJivaNCTlhHh15yY6zCrvO/wbp5KyFYcSEhs7/wNQ4MxppJPryCr1vPHI/NUV
	 I73GI+Fim9ntqJR7GeP1muBhUONf13TlW+EYgOdJj1JOyUjorvt0cxis75ATbczKxmMpZ
	 1EKIfkfejwzSiZsr/tQ+X2ATXpcYQlRt3dFXBFv3x/heLSslKIpGAnjiqMa5dP8z4CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797084378;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
	b=jYkyE0tL5gUESt0MxG06CibG8IglCAbescJw57Lki1HvQCXVByl2t17yqTqjDVJmGYbU
	 I4KjUCpl9xa/TDF5tWL09+w6P9oQOodRyhfajjDSYye9vCgHhAa3ijnG5qOPPfkxaEh2f
	 +iwxT1oFW6emxz80YLo1b7r2dNOza8qFTbLQA10UfK6lazQ+7A4pVsL8/ghZn9r8nT6SK
	 fhoH/x3Jyszaf8ePE41S5n7LdT95oOItgdTRSXwtud7chsAE084wSWnT7mRqROLg5wZIP
	 olRKzih91s+VKTFG4jwIsdVBql7Xka65jAIpVwRpdyb78YUm1ZXy2SN8k6PjrTev8WQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkJS09Ud;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C900606A31D
	for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 14:06:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C900606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IkJS09Ud
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso1445005e9.3
        for <linux-kernel@vger.kernel.org>; Sat, 12 Dec 2026 06:06:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797084377; x=1797689177; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
        b=IkJS09UdHnSTh08F2fK5BSBtQ/YV6ZiJDCPgFAbc8mKETedkd3NE7HeT/Ar+D2mQch
         b6oNMcu4DGA1C8JVaC707AdAy1zHUhnWqeGVXPj6H0K19P/QYlmTBOdLwgiqnk5Ja+XQ
         EgdwK/zuJJrpUgzGXi+YgUmvOal0LT5J/TFQy5jdrDGCWp53HTnCqFglOuVww+qUW+fP
         CRVEv26BGLEN7dAF1vh9Fr7Kb3Qcchf3GXbGR1cq8wfSP1I6BvcB4ENkjHZp/5p2GJI2
         9dFXbvvJ06Z4Mw5CMtC3Ti1gINUeQ77wHuQqsiE5EtkvKupwWbVFlhyI2qrJK+flWINT
         h1og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797084377; x=1797689177;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uuW7j/KfTAl8mXF2afqzTtvqIGcGmtCPb7KIJWwOM/Q=;
        b=DJocIH8Me9uqcUhOhURYs5U0H5Cc8/GSsuz/AGoDE37oyAhPe9BDrOlsGyTFI5YzNW
         0yRdwXx0YMnDb9QFWKp5BsiLq2webkk0fjsl8HBRzSVbrJyrJkLbYHIzmtsPje0PVv7j
         cKnnOvN+sJxocwhkhSSZ9ab44X9Bv3hqXBsfwelObaIAfc5c6dcYjwZVqFjK7ASqdbaA
         J++FS5XKcPUiMKO6L0wDgIqxaYTlnaIvxrBXDAu1JMCsIhKwa54MXP6lwUZbWQomOLQB
         QHvgjh4FxzRLrdtSEWBuccKIXViR8PX+5JR7J2NXfYjZdhP7XdTRL7BMuQCijCj7IuZy
         R1qQ==
X-Forwarded-Encrypted: i=1; AL+hErFsAFiVij1Ff6k3AurC/wTPKdFV1xh3hMzaMyTMCVuApdfRIE9sVkzFqutl+wFLIgZrPN4Aw4gXkYJBk1U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+/Dt1VXL85gspXYHgv/zTeFzfxZTr4HQpMGwAqqHM1PVZ4WskZ
	w0ipFZ1dbGDJc+kzIIneTNMz800mh3zKbU43PD6OwdM2kfnAKLpIudRA
X-Gm-Gg: AZFdTZekrCP2IRbdlMLnS+EH0QIQK+LnHAhDQsnu2Eupsvb6eNLNlponxBcM7JmrPnc
	CBCjnWNP39W9oT4HFmpajp3nDWsmnBqleHDP2oyg3BZFG1H3lx9NxjHy1lSWaRgCdG6Ih7Ao+R6
	3hn3XsU/IQhyFEF6rR1wg3ERbRV9igUdyeRts7Oq6Qy9yMbovjORxDsrYtCyr0x3ii8D+xgweL0
	DZFR2m0eKtf0srqGB5pSlUGz9ry6mjpvb9Z8OYxdgzKX8VizlPgW5jOmYZfQTOEiv8xL57Pie+J
	i3zaIkwZYW2hbr/xx7OwM+EdtP1XGoJtitWV+8gAhFzgczCITZEAJrMBuHSqEAfiRbQhh0LYWUi
	B15JaWld0+I88Wfa9cp+7BV7Lr1F4rFqe+5CZQTm6Qn8sKeN6ziQiAcmSZ9/wl9ioH2qIibi+Fv
	KZR8fvqlGz/MGW3xLWdIwOzA9o7NWl33GwTyyFsZQVysB7t19f/HeR/40QHWsVFw43A+4rBGO9q
	FnNgz3kcyuWUWNjtG2of+eVLHL5swyzR/cfOAoxUT8bfRXHjFiA5NLqe54VghxY86oPNGaWFSKN
	7JQCCIho9E4TWaVWVbbF8wExwzVq2Eip4kk+/c9jtBuKZgS1cZi79f32o3CXtWqs61QA+KC216j
	ag1s/TfuTYFqLPzAEPS0x8tJkJj7prCW73vBMxAA=
X-Received: by 2002:a05:600d:110:b0:4bc:39f8:eaf4 with SMTP id 5b1f17b1804b1-4bc39f8ec8fmr970045e9.4.1797084376609;
        Sat, 12 Dec 2026 06:06:16 -0800 (PST)
Received: from f.. (cst-prg-94-174.cust.vodafone.cz. [46.135.94.174])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc27a33c80sm107498575e9.0.2026.12.12.06.06.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 06:06:15 -0800 (PST)
From: Mateusz Guzik <mjguzik@gmail.com>
To: brauner@kernel.org
Cc: viro@zeniv.linux.org.uk,
	jack@suse.cz,
	linux-kernel@vger.kernel.org,
	linux-fsdevel@vger.kernel.org,
	Mateusz Guzik <mjguzik@gmail.com>,
	kernel test robot <lkp@intel.com>
Subject: [PATCH v2] fs: fix a sparse warning in fs/filesystems.c
Date: Sat, 12 Dec 2026 15:06:11 +0100
Message-ID: <20261212140611.881932-1-mjguzik@gmail.com>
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

Fixes: 36b3306779ea ("fs: cache the string generated by reading /proc/filesystems")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261205021350.CpVtXk0E-lkp@intel.com/
Signed-off-by: Mateusz Guzik <mjguzik@gmail.com>
---

- drop the null cast, updated sparse no longer warns on it

 fs/filesystems.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/fs/filesystems.c b/fs/filesystems.c
index a09f4fd95ac0..b15bf7c833ab 100644
--- a/fs/filesystems.c
+++ b/fs/filesystems.c
@@ -283,7 +283,8 @@ static __cold noinline int regen_filesystems_string(void)
 	new->string[newlen] = '\0';
 
 	spin_lock(&file_systems_lock);
-	old = file_systems_string;
+	old = rcu_dereference_protected(file_systems_string,
+					lockdep_is_held(&file_systems_lock));
 
 	/*
 	 * Did someone beat us to it?
-- 
2.53.0

