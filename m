Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796535914;
	b=ldgKIBmwWkMLTezOQG2EP6h6mq34pqjxKyGyWdm0q2iEf4nTVFIvbDtcVnefXe3lbzXp
	 MvH90rgLQrVqFXNJA/ul15FBDV0YfG0kSYhhpOB5QVeW2DhlqaRhiVWSXktqHczQSfotk
	 IIWVWCLlrBiQhsB6o4m6p6F9JPpbV0wLAWuE90Hq7WhOSJI+uDtJhOxlKUYf8KM+ANep4
	 ukaWYLGiF0H5d/+yYLXPZwgW/3JmMgQETuayguoPYg/7gUc3oDd4HbcoVG/Aw54yf2Y4m
	 UEFLPAQeLm2C1CjLOu3zqiPbrAR6GFnA7DZHhSR+FPX02O5zMRACvwiMXDVN2wDAWrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796535914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
	b=DL/dGQJWr/xeca/w02SkWV+9qksJxBmuuVQ67Ha/BlbxGndwFxQhIbmIgxEm9+5cc4Vk
	 4iplL+8o94YqjCgDF99qf2gRVJ0d/uvkK5KxX9kZqVLCVxdnlKHPlywAS/JeyBwzfFaKa
	 jCPbfInzKThC7lmnWoRstOHpO1EvJ6ZNPKacoi1shEPa23Jm9e6gPzrczgo3wJR5ozK0s
	 MKeHfsAbGSpssfWRv+cRILEKmDifsNHHCSNdCjkGWEO9PibSS5HJ3knpVDG8nnf62KKUM
	 udC4RESblXYyzel8jfxlb1VuUTb27QL2AEqCK9sNxvj0DhAPSRzAq4oPR1EbZvoVYrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXmEaO1R;
	arc=none smtp.remote-ip=74.125.82.46
Received: from mail-dl1-f46.google.com (mail-dl1-f46.google.com [74.125.82.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5036606A339
	for <linux-kernel@vger.kernel.org>; Sun,  6 Dec 2026 05:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5036606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QXmEaO1R
Received: by mail-dl1-f46.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so3883103c88.1
        for <linux-kernel@vger.kernel.org>; Sat, 05 Dec 2026 21:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796535913; x=1797140713; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
        b=QXmEaO1R+H5+XRsy4y06Ok6/vz7RPBshHfc2KxUsUpNESZJ61bgRvYq+9+xYkRxQ5+
         6l5mEymH1vVe/KWeAw3+B5UicJlisv+adOdcqKjr3qMUs2gdH1pG1csAdP/feqJDP4Is
         x5TYg6F0FZ0lvA/TnKbL5E7vlZ0ylgSiyuNPHL3fe3YC/lx2Gf23NE1Jsd8uPH6tQBIt
         7axw3+asWXDxTfyh3fsKwQoK8PdeFCGFCsN+Yt0DeFhlWf4vg0Ng8xgnFbznKWzRvYeI
         sagWhFgGsKzUQ8qWFsJ7+wWbw2kZfuOZHUpP3Zp0aLHOQwgRhiLvX7ODBKmzBGqduxYo
         SqSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796535913; x=1797140713;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sr+X60CFFgSPCJKNPm1Et+UKJNX/ECxPjYoJHeXI3KY=;
        b=ZX8n4E5WNU4P3SOMjAM0PiCgvfNTDQc7uSKt4sbFZNaS5npMhTXUF4StNLUdCrkfUL
         Ub5AxQjLy0Oloo/GnHrVqGD33wRatlnzGaO2g/laFgVMNnZH0IA7q8QyB0EOM85V4UG+
         jt4dC5E5dGufO/yD8rEsUp7C1L2WxI0DQF0diiv7rJS3T2L1gAQjpVl+SRagUb4zi67O
         cVdbAb3UcfnK8htWG1hfoi5mUNUVMw2pRhs4V1mmUbbmB+zzOxHpBED5hFhhFGIAWlbd
         rS17uGCm4z8wPCC9ZAvmm9bLMkf9GBpd46mR10Bp4cpyzgypr1gUK3wINAqcwFXrwEbl
         HHMQ==
X-Forwarded-Encrypted: i=1; AL+hErESNkO1Y07nj43m1EjIfxG9MrwnjC/UE/hLBhaTHjr7WJpz/IYG55/bwUrwUkQd68f03rZYu9Q9J8BisUQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/Nc6rEtLcAF1r15jaFxd8GoMryswJAy3JdlFV19MQqcCu4gH4h
	zOSPU38y/LXAWnomP2azsDeuIM/iKwTJsnNDHc7dE4NoZKVN3welGbCg
X-Gm-Gg: AZFdTZec2TSZ7+bHDcLdoTAQZnAmgmv2g6qJoqX7ZBf4YkD220tkX8JUkjdgNyQ9qp1
	viRKAdCb4iUD2rmj3OrwDgN71ojN/h2hAfRvVb287XSh4ZEtTLpy6WsoxTJfTZG916tz0+Jv/WN
	GVQ6U/RMkj3eg88zS40c5+10WK93T6HHyQi8d7PecGDIha85RLzWwo4Syl61PgKcjXgNGcqe/Ea
	WBczsV6jIuJNyT2QUKHxT4SozBa2Lmps8VDUnIDUbzZMfE8ThYQ8HD2s8ayYMtlyTNhQLHJUo36
	TI5KnOyoc77gKQONnqehLHNfsOJcwSCv9Za8iR7fp/YiY1Gl9Ao5ViJtsc9PiUPyRxrXj3zmGX7
	W8EKUmfFmaOqK6WsVKDed4qaj1YZafvZSIccHVYxA935wi/vm9eTMxKYtIU5qErUzLevCUnQXdv
	losPM8aHcZOFMu1jdY4YaHQwpcXsh8WkaVkqXfPUFt9Zz82PEWRXjEWl7fQEIPMAPZKkHc8nlMX
	4SGD+MOITJsCGKjFWLuJYnUUQFZBCsxw8rwOK8fL3cYEoPfERahFcsUCpJ0OnTtNcRdJMnlH2nG
	mlMiJSbkiEK3bfV/eGVF8MjmnVZT3gBa68hzILHoiwvh/Jk4RfhurDR3tSxjNPP99MAKBpCEvbM
	T5YswvH5wc+yY
X-Received: by 2002:a05:701a:cc82:20b0:151:6e80:baa9 with SMTP id a92af1059eb24-1b5d70c4fc1mr6101643c88.12.1796535912972;
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d6480265sm23377865c88.14.2026.12.05.21.45.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 21:45:12 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konstantin Sinyuk <ksinyuk@kernel.org>,
	Koby Elbaz <elbaz.koby@gmail.com>,
	Oded Gabbay <ogabbay@kernel.org>,
	stable@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix timestamp record release on reset
Date: Sat,  5 Dec 2026 21:44:54 -0800
Message-Id: <20261206054454.2995902-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <2026120513-showman-humbling-e729@gregkh>
References: <20261205063651.2523441-1-praneethb2002@gmail.com> <2026120513-showman-humbling-e729@gregkh>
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

On Sat, Dec 05, 2026 at 09:25:24PM +0900, Greg KH wrote:
> Then take the time to do this properly, i.e. do one patch, that you have
> tested on real hardware, and get accepted, before attempting to send out
> any more.

Understood. Please do not apply this patch, or the v2 I sent earlier
today.

I will not send more until one patch, tested on real hardware, is
accepted.
