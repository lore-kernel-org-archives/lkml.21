Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796702435;
	b=VASqNVe+9lzF9blxr9jlGRzxqRt9XosQxW9EdHfo1pNrCqwAkaSamTK8kvdNoDcxsgWU
	 ge1Vlspbhita9y463XufqXvgRAKpo8sFQSts2NkKL/DTyGLRQlzBFYpziZZd1nepNWj6C
	 chrhVxb5gVlToQ13zTSq2hRKxlNxtE2r+H5GsCZv+08y0D7ZWmrlnyQ9OVeVCzPo6F4Od
	 9EPiLhKE54+tj/2pgrHlCEAwkRl1xeFjtU6b7hiasQUwn/bRwWmQh5KO0n5SEYo/iVnRI
	 gqXojGLVpIGS91wnLRLX20D3w/LzDpHsYJF4vzVYNVX36BlgUJtA4wmYD5lIK8W7mlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796702435;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
	b=QeuvYXHqoHcbPJaY82dFI/F1PtDh+ZbSRU3SoQBj/nzxyrexBOqfY/sd4/HRYZio8hi9
	 cEkyqJogBz0VvkYqwQ2noclViSCiTf2R3YF1HdkFTamXUsjqnKW3yI9GPF/vp8NH5uMCj
	 SAf1LfGaqFa9tarBfuEr1clxJC0/179F8NrwmCSgaFWcH3QSFuZcZ9qudYUrB+RVT3ymM
	 y7bPVV+F3+uzEdyy9aLxbHpVf6WJGuBa6jV4YrkdObDYxy2kSCtVn+GtbxlVLmcae74mP
	 A68+Utki9veHot1YEr0mxqRcRdFr4vq4CQvTF9L0hG0Hn8GN1KAJ0i847tC76zPZX2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLlpgElN;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF891606A334
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 04:00:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF891606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CLlpgElN
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-385d8a00598so5694527eec.1
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 20:00:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796702434; x=1797307234; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
        b=CLlpgElN2gXY77QIDJIRY2+yi9VlTP6zkgn7c++YRXby4bKnwFcvClNK1lZZzRm/oa
         OGwvQSyz4Eh9/N6EDATrBONgN1ShRoliHRawhv7iG1VLrbw5+/YPL4HtFbyJTqes1IYW
         Cv/ZNEVnlMZ7hP9fZrow+9dfo2eEYPz4/sLyXzeZXi9FNEcTuk0KmupQNFcXyshYkQSB
         N1ayAvM5cTGfEGSM/TKQC/fTEGZCQ8VG+wCYWEJCJgQ6qxkN1U4O6MJiMiDUZSrL6M/4
         h73qdkB3D0KdLmEMQH5hDmxyJR3nYhGlXxyVHf34viRyCbcH/9QtOftMtDGdTpxXUXG2
         aOTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796702434; x=1797307234;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=L6uSv7b+Oz1TZTbgR7fZL+ZP6xFzR5oc7yEUphKch/U=;
        b=lkMYp1EQZLMlIOa5m8WqxS5szcMisW109SCyjWrsfUGLe46vVdO75wImNEXTmYgVVX
         6XH/n7GGB36Yf7mZfFxEl1TJDK8hDAIFSHE5Vrhs+TDoAGL/ghk+C1a+kDpk0H3tum5Y
         a1t14UyNUQ1F+X/n7Wt2OhsyydDjFTWtFwRzruGE27a5gAJ/OAW4/e9NaN54GA/3L0PU
         lz/WRqWuiN4gDR9Ww3/LHsSfDyRvweFCcUcLE4mp+qhCR8ZtWFgNR8Q1rY8KMoEO2ysr
         Mv+6fLf9oThjkV35eNQ6N79GzblgINpIdwm/OjsgjkfV7EvHjUvS3EczytQebducYV+q
         Iyeg==
X-Forwarded-Encrypted: i=1; AL+hErGQrspcwhjBFz9ljpN7Ku3qM93niMxogtPgbbPPZBPm5C7fQ2QltdfgkMi/lspOU6QefVnFhuZni6b6dtU=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB2zZJE5d451duTtIzwPCIs0mNKqGN+SJtuzfNg2PSyAulcl6q
	I9Lrq3hegm0aYEC4CtFPGrOPq0Xs9jYw2qh7MFUYveDuVuEP08e7Ewaa
X-Gm-Gg: AZFdTZf+dBCai8XoDyVngO09RL0pukErZYtPjTYlC1u/jruEKGV3Hw9/ayVhDrZQbzV
	kbOsy9+IC82h9mNJHn/GdDb4iLuqvvWWNgKvakRUGoRy4GvfaLZgDuSjPZSH/1xkiOC+OPqf+5R
	M3gyHWU47mqVsBKsP+ojGeuVluC+FHzq9oSJJt5TU9aXpjfvaqm4aH/JIx4WMe4SoDk9ZHk3J+4
	JnXOvUEbPG5+Z3hzgIZZtlamEO6ZX0htpM0AoUR+93ZNUqxzeLjzODeFgXIdQ9QlFzkzsTDx4kl
	gcUlVoIkwNKdie6TuyDDFPKOi5Emqf4nRLY5NM1pRGY1pjfYlwjWS+1022thXIA4lwFkJFGRmOV
	KDFws7mVphjTNeiRLwH5vx8GU8wgia39wI8xIsZKWSXwWH+ZKvWDjPRrlJDkyQ8Cj/YviUBqK1b
	XcStSiY6ZTc+7A1WcbLv/DCWFBovrpJufsH+DzEj4H8g8QqaYy4xbl1AqjNsI40gpjYZ4Vp7JKl
	ziXA+DL1txQ5b36fJO8ABQiBfF4hsetvy4YyqCA8wslXaa5kjEO0n7o9LSbC5RltynX7MkjG9ox
	hqMNA5YhcbOuU529UMTaICMYq/QPjvFNrRO9AepnlTmCO/FsZ0sq3fPxbtbhITq00IypJ8Y0SIo
	MLZiYJccrgOsml0SLzon+NLRjK2tYMg==
X-Received: by 2002:a05:7301:4892:b0:386:a8de:2bfc with SMTP id 5a478bee46e88-38752139e71mr10841866eec.6.1796702433680;
        Mon, 07 Dec 2026 20:00:33 -0800 (PST)
Received: from DESKTOP-5AM7B5E.tail07e0cd.ts.net (148-64-100-120.PUBLIC.monkeybrains.net. [148.64.100.120])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521bb842sm45739461eec.15.2026.12.07.20.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 20:00:33 -0800 (PST)
From: Bozhen Peng <bozhenpeng93@gmail.com>
To: Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Mingyou Chen <qby140326@gmail.com>,
	Ilya Gladyshev <ilya.gladyshev@linux.dev>
Cc: Hans de Goede <hansg@kernel.org>,
	Armin Wolf <W_Armin@gmx.de>,
	platform-driver-x86@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v6 0/4] platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT
Date: Mon,  7 Dec 2026 20:00:29 -0800
Message-ID: <179667650883.19611.10414382341627136950.wujie-hpt-v6-0@gmail.com>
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

Hi Mingyou and Ilpo,

Thanks for the review. I fixed the *const spacing and defined the
three feature bits as macros.

Bozhen Peng (4):
  platform/x86: bitland-mifs-wmi: Allow per-model hwmon configuration
  platform/x86: bitland-mifs-wmi: Describe optional controls with
    feature flags
  platform/x86: bitland-mifs-wmi: Allow skipping profile restoration on
    resume
  platform/x86: bitland-mifs-wmi: Support WUJIE15 PRO HPT

 drivers/platform/x86/bitland-mifs-wmi.c | 134 +++++++++++++++++++++---
 1 file changed, 122 insertions(+), 12 deletions(-)


base-commit: 651456dcd86b1c066076ab895490e8557e2dcf9e
