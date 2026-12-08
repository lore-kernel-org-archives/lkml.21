Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796755021;
	b=diA0yN0wv4GhI3ojOBhFftmmyZBXW08d/1ix5tJhtrHPKdmC6YOjFqJ4ZGe9m5fL8Os9
	 IRU13CaF+tu6V8yi3dq32+FH7wjpWLcG8y5HF5gkimZha7f/A8OODQawY+mgKxTB+uxEx
	 ypujpwGqxw3N8X7erkHdBCEsEIA4exz1/wdgkaqJql6ExG+8yfrH5cDrS5wbsu333qv65
	 T90/gKevVU879cN9VdNBu5mUETdWgFlsvBSWdeUkER9vjDmuE/8cjDhkaTyjDfV6nA21K
	 ysLCbC6Qk3C48kVnZBvtdnpy4SHx7No1sOrl6RmXJTXm8x/dhrniK34CiByovlE4ooA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796755021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
	b=ciy6dp2EteC1MBpz1oy9eCeUTiPOa8fd8U+fikqXoYJhpgc45U8cQDpGUi6hHAxawzLJ
	 EU2SaPWSNRfErESg21227I5hKWH+pMsvyoVOqo85JpYgo5S+qUi05YQKX53+mE/Jp02UD
	 o72HpdpmUqlXu3uIZLBpyRzHx+JrVm9jYm1w+P9zlcWa00NyGMmGPx4F4Eb1aehj4HEa0
	 ZMh53g+2Bfhw09rrjINMVgqpHxhJUuwfvJ5uQEvEUgiDGpfImOGV0lqkxBz0shJy6l/Ee
	 H6mq3S2ek75ZKYwyhQXkAeKSTpXPXUJN4FBjt39w2KV5bURo0reN0xJOpzo1WOZ6RKg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qT9WPQMG;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A24606A32F
	for <linux-kernel@vger.kernel.org>; Tue,  8 Dec 2026 18:37:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95A24606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qT9WPQMG
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-48dfc0421d9so146506f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 10:37:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796755020; x=1797359820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
        b=qT9WPQMGpQSt9rwiaBack1Yx8NYE/XTZ3Etjsl4Lb2neaot1WYVPVBPJM0HECe7G0/
         pzLv0TzW9anOKEhF64h8ogrL9p5BWtWuz5uGl9+UzBPVxwqMq6CvuWu95kwiTyqdQwR9
         IP/Mphm8+KE6JNIDWe+ipuUSzhQKKLo2rSIpYhRpcQ4lhTcTxGft+EcgSnt5icKLhq4Y
         GQJknOrG5soyifRpXL/kUHSp/c4DTkqztaE+kAc9RXGiHyVarY50a0msVY4W75Hfih3/
         xn/lQTE3FD7rJl2ybYH8tF0oeZl+Z2hU3uenXydovO/nlW+4eZeW2ye8wWAAjLB3zjbC
         2VZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796755020; x=1797359820;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=n3UUSl20KCkfRLaKpEL3zjeyDVGnSPONKnSFQhRLlrQ=;
        b=Acmg+xd2ZX68E3q+qYbjF3iY0A1epk+KKd6i+9Nc2DdXH+hhu83GpGaUS2apIFuRIv
         mMSuY6FxiHQlhwLOhegoLs/fS/NpKk852A8dG1m88Lh6BoOKoKwLiD5eol/V19v6YXV/
         N39itlKkScGcdRSWGbsk/wj0iGDRCBU1hUoqMtZTLiDSnmfhZDzpLrD/qAuvA7VzwMza
         2L8fNvGMTz9lWKxeEUnznNGOPEupTpFY9BnTaglPA6pn1pXJmHAqf/kZDWHyd7OTZz4d
         ZAoSe/8S3u/XkdOAP72ndPVHO0PQS2wX/X5Y4W+912edgGoweQRG+QLIs+TMCBWNuCLh
         iX3w==
X-Forwarded-Encrypted: i=1; AL+hErFeFE5Ejq46c3UhVBZeZTgbzpaBHfRfX3jdeARx0QWFcQCHpUH4kZCzHHZcvu/eXrMT38kw4jffLt7c82Y=@vger.kernel.org
X-Gm-Message-State: AB4q+uE/wLkjwqRKkmiCnXPhkHAOMNWX4mqjy/aKIv00geX9Tk6/r9vd
	Mm0iU/DS+FbOwFlwKoNBAPE7kNyg9cfSxIjWLvXqLw9kA+H/Fh162OKp
X-Gm-Gg: AZFdTZfgqnQOBwkwY8IgeSMLelMvDrOBc28qqkkm9OBc3Xk/7Bo2df0bbQB1tmsbsTS
	3JdCKGYgeUz+rGqa9TSjIZcK0bssyYycJhkLcK6s3cnYMgO7i8++4RtWG8ty4+REOq0VjWlIzWs
	Mrz5Miu09x6jRcmuUGO/8Mv3rIDWqWf8QwIDxdbx0sr3fnvnZe8c7G7+XxrZxC/of7oQck1nylH
	GP/oLMJF32EtXse2pysJtE5+qtbGGtOM6jNjHMUoUmTmSuy90n5QmnXL31JrcIBydvhqxhr4sJ+
	aSf+DwGx2AlM08TTCIczCAppor7Za/0cv3qFLrJjp8fcKF5DfV/MGaOkz1WoGLPSU3GYt9s/RQh
	UERvI7+bXIxU01k1nf7Lfgb/ejPRBe60l0jtA/dOnAXpmtcjkM4hSUQ/WzuBj3gsmTeV85S+HtF
	71VrPsAVccMzJZ6AMEffG09N2wVPCOg4Yke2opwPfmC8/ZUaDpKfvd577ICa7fmHwBCUmSVwb17
	836gsFZBrnlzI6pJir2vZqdmmShvjKwZMTQt1LNqGeI//v2Eza0P7d4pMY+DohCpi+ZL82cCi5O
	D9UnC70eNBcCNoJxrCg=
X-Received: by 2002:a05:6000:4545:b0:4b3:f000:1bdc with SMTP id ffacd0b85a97d-4e04aa168femr251239f8f.45.1796755019807;
        Tue, 08 Dec 2026 10:36:59 -0800 (PST)
Received: from kali ([37.114.146.79])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm692122f8f.20.2026.12.08.10.36.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 10:36:59 -0800 (PST)
From: Tabriz Hasanli <cybersec467@gmail.com>
To: almaz.alexandrovich@paragon-software.com
Cc: ntfs3@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/1] fs/ntfs3: validate target index entry in check_if_alloc_index/check_if_root_index
Date: Tue,  8 Dec 2026 13:36:33 -0500
Message-ID: <20261208183633.76477-1-cybersec467@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <e010d85b-62aa-47db-af91-fb43026c8b65@paragon-software.com>
References: <20260831142344.472594-1-cybersec467@gmail.com> <20260831142344.472594-2-cybersec467@gmail.com> <e010d85b-62aa-47db-af91-fb43026c8b65@paragon-software.com>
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

Hi Konstantin,

Thanks for applying it.

I noticed the applied commit is missing a Fixes: tag and
Cc: stable@vger.kernel.org. The bug is in the original fs/ntfs3
journal code and affects stable kernels, so these would help with the
stable backport and CVE assignment. Would you mind amending the commit
to add, before sending the pull request to Linus:

    Fixes: b46acd6a6a62 ("fs/ntfs3: Add NTFS journal")
    Cc: stable@vger.kernel.org

Thanks again,
Tabriz
