Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214210;
	b=C0tNBgGU9z3QW1rioq6GubBsFvfhbw1i5LBnhXo9jVt9vT3Edk1yOyG38KBtJnjzerBu
	 Spd8veMYSJLpyOajAyF4PO8y96vtE0zf/YcCu1MQ4iD+6REiTYGkI04WRXqVsqv/lHuen
	 rFH9HkEYGbzYxiCXQZKteiAnkGKmbBiIYy/ut44FaxkHW7DsWmruAwRU8MxUQgOEu3UHQ
	 R+3GD0AKpgOtnz02vqrUEqMGi9xkDhTtvsVrnCD4OQhrcrcE1sL7tP9cAOYSuEtobdZ8O
	 87rkHkgOQhvPGdehUvXRgroQ4TjbmFn8Z0hLwzjjKli6j351Kfx1VjexenilN34VJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214210;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=;
	b=HL3yongizJ/JhmRWed3cXyHkPj3ilK+qUdTZ78sfVDSWf44m6dCjlK4NPqIS7aBUJT+t
	 JrpczBrXeiWNp/jRI9ffrebEaf2r9HA917m33LTIK/xWFuYJwKad+Wd4UYib0BG+xNlne
	 B4dB1zKYP/boECrepg1LgZlUZwXahAIOn6eeb649p62KBRh3V36T2vQk4F8RRdQ17nJCD
	 LpOm7NDm+rL19UgxxYoAylUaxg2aaG4Xi67TcG9UcMWiowZhxzR4EfeDnsJJtvFJem9MQ
	 TO//DbLn4BnrQa6TNLZSJOkiJV1fdhNl9lzYSjZCt/IGY32OwIrswDBZ+cb8LIaI6Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="NBXFu8/H";
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F944606A339
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:10:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F944606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NBXFu8/H
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-85a5455bd3cso1786607a34.3
        for <linux-kernel@vger.kernel.org>; Sun, 13 Dec 2026 18:10:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214209; x=1797819009; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=;
        b=NBXFu8/HwEBArFW+3n7o34Y53OE+6tMMy/tw1PwmLXFeaVwqwHq5ZTApsCt34ekt9+
         bTHyVgwI8RVteUKGlFMnNnLN2J/vyTa7dxmNQj+RHopyUIMriJfNxhgFDz9YlkTv7mUa
         2fBtLiwMyqh75Eda4c1YOkPXOigrrdlN3QjCJ2YRnznOuqnkzunTFD6KaETKlJZFp9kN
         jdUEOBeAHXJuYFEFcHlAprmkfQbft3fy5zXK7iHXieuFs0fxh457A3LkMVou1EB0Hdy7
         FI37KPNx2DbcnZyKLE1lOzPwMwepkBITRYgf7qtfHuh17Y9YxfE5obAwGxAuZ8kkJ8Ck
         Q3QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214209; x=1797819009;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MmMirF/Q1DHaP0NXgw9uKKNwgA22SwK0zTbxNvZgMxA=;
        b=UmBX3Sf6MtU7I+eV8r1Hx1qNM2+zZLkYyQksKRkGAZI0X3JgGfA7ybzuQD6BCh9zCI
         Zgc4yFngNq72acYAM72vy+++ThvZY+9tS+CYgxw1ZB3vyAfZtijJlN+LX183pw89yOYP
         8YLXKTwdWqAYVHCTmK30Mlj3Gc87T/YLWfEMfmuKV8iH7SejtdxlnKiTiGt8mV3DRwr+
         hviKkvQyzs0dhdlgmseMEmProeZU8rgSDK55n3Pgm6vmupixrSKcWhqWmtXtYfBa8dKH
         sUyhPnSH38TojyGWj107m1PgyRLOqOayQyWDfIpYvyDUSYfKNykQdjNj9Dt8eGWCWPK4
         wgBQ==
X-Forwarded-Encrypted: i=1; AL+hErF4J/sqzR64cXjfx1YVkdTcF8hbns6+QAF6sCUbNIXQKqpwaWJgWqBaRf0PwN8GiqsFESerzQpNO3XShhY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8LotMeWzlH+BZ8IH8COCaw7d0GrcbGLlRX2+IgEkw1ryaNMTTu
	q5qlhtULOls9BRuaET5UngSsdG9dKJU6sPED3JKwPubOiN/SeANEUF7A
X-Gm-Gg: AZFdTZcN+C4Kj+dKQrxO5k1iEYcQsd8KNhAUQinPIz40yojOD0kdHli9/9aNLk5KqgZ
	t+KIbsxPDYTB8p++Oh6vgvdwbsWLJq0zzvfjbO+ULroY1LRWPkrVGsAufZ4a2aW7PokJoupJQON
	yuQ3+vvhSTXucx6e9OtgqzujUIRcKRFQh2h1hHfw1Ps8iH07aAHPZkPq/vuh055HPIEdorj8v4D
	onkPiW03zRVHzk94oAAhoIC14smKvG2Z60+zlWOmfoehlO+hKhj+A+tDGTtR1QHqgv5ZIwpOcyp
	0++iequY6Lb5b3p5EB9YLLnPwyh/XsFTf19ay8I0oOdmj47bNo0zDgsnrOtqwlH24EVnrOY7WYU
	NK1XHvMksY5LsnOdrqkuLVktIugEW7c7rGqu/j/dy4axeudD3V3TlFJxQQyr/ncTZiC4odTGP7L
	BGcZUw6izgpY738EP5M2vB7DpcdfpUP83AefXoT+UAPqEiOC5vi0nl9eztWnlUhZprmjwkFKlLv
	7ygVcKIIW0NporwzYNk4BktaTLNwvrffGAexJC5oo7vbabgmR+tVutKbF9mAK9nUK5NiLzI5Mfe
	lWnoStZUUuNw7ivn5Ww+ZRAM7/ZNPwnRwpXUWqLMSqxfEf5/kcV+i7lheWntNFmodGKtlB7bT3b
	vxvh7dpyGvfSJSFSKQq61aPwBGdIeSQ==
X-Received: by 2002:a05:6820:4def:b0:71b:416d:eb26 with SMTP id 006d021491bc7-71c6236241amr5244248eaf.24.1797214209287;
        Sun, 13 Dec 2026 18:10:09 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c5daa0a88sm6366735eaf.3.2026.12.13.18.10.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:08 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: Jiawen Liu <1298662399@qq.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
Date: Sun, 13 Dec 2026 21:10:06 -0500
Message-ID: <20261214021006.2367399-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
References: <tencent_C5BEA8E814525717C58919D0F197BDD2AF05@qq.com>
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

Applied to for-next branch, thanks.

[1/1] mailbox: arm_mhuv3: fail frame init if cleanup cannot be registered
      commit: b391f427da84

Best regards,
Jassi
