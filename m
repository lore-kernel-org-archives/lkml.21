Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.73
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796685015;
	b=euYEGvvRcDi+YyD74WWJQRrjT3Y6qUSOj9RR8nQviZaiiAvXH6JcC1iXUWE2I1962r0O
	 kYB5B/k9P/61KmFR/yzSp+sIi3ZQmodxfLrDyYyrGGeIRGTcG5X0TkUcmpcLfzzj1q8Iy
	 ANAvbxoHvo4kTuZkpJsQKGK9WshhtqwTaz2s2WYMIpTIuZje0v3ABYcYjwuJGH0JdJf8T
	 CxVfOMMIdBduI/aNJ1cYuOKeU9cqhkv5KrchmP4syX5ETWXVmyxvVz395Xm0u8bH557Uf
	 Otuu0vHuTm4HJ12qnH85ZGLfSFlWTm0QrLvul3Zj3i5i0yk6a2Zi4uplVJxpIUm9vOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685015;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=n/tY2u6+tfEa1mp72NekDl1Horx1kzuyFsI1HQndrmw=;
	b=Z0j05gDqMN47TXWZ+dP00ss05cAY1ZHvAO7eLE+3nA72Tki1VmQt5ooF/Fy90btcnp18
	 +eD/evA9FcN+9/tfDTLQbu+LXr7QMM7T46UcirgPs4K0ArdXgjbLx8t5ZvKIev9sdk4aF
	 Ls35nfomuYtHro1PjM6mbEGlywAvaOgYcc1js5YuZbMDEPfbfmuQZyZrd4i2tPGjOn7xr
	 HBhR4XN5Hou/w0R1pNcIRqX+Ls3KDkA//DxKR/nCE8a7snsuDc0gUohSB+AoK4AFWnPBq
	 JvqQdiuZTPZFYMVoXwJooUuvy67XSh30tWby+bwQIScdniI0YaDck3ILsLF1wsZtpzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=illinois.edu;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=74.125.231.73
Received: from mail-oa2-f9.google.com (mail-oa2-f9.google.com [74.125.231.73])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E48D4606A32F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:10:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E48D4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=illinois.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-oa2-f9.google.com with SMTP id 586e51a60fabf-483a5583c7dso67521fac.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:10:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685014; x=1797289814;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n/tY2u6+tfEa1mp72NekDl1Horx1kzuyFsI1HQndrmw=;
        b=ereNI1/egx7i/NL17jLnY0EbjM5OGeQLGa9S1clterV+sAvzh3KegSN3ISaWvbcy+X
         TdiwiUR0RBbQW/DeS6/pT7kM4WN0XEGdv007nGAtnglEv0H1HyyN9aDwAa/3dvxLiHv+
         wkqjnixR+PMIpeAN704Ob+sZw7MQDXJqgMp+5lDLoERhHju7Op2ASbJ7f2ekJEwvISsi
         n8Y9ZNGKl/qnRec5c/Z6rlTANzUScpRq98H+k2jaDtE4elpTLMBVP4DbMOOdu+0VA+K0
         xjwxGlvMKxwbKJT6s+UGHJqTxrvMkV4qxAwjEKU1lPlZ8gMnrts6zwC64rnF6lTZBqJR
         vSsQ==
X-Forwarded-Encrypted: i=1; AL+hErFrM5MyxYoVjXePKrQrJTOSNAwm0jJAGXroDjx0rA4wKtaqXHn9XFv4F1KKfUdInbeZ4NbBJJ0+r0zY9Mg=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVokpipbASxa1d0/bzlxVqe5A/8Efm6qZ7zgxtIFDkLsU2pGIu
	HbpHvVaNQE6FMfuMP+QQIwKT1GBpWYZbfM8A2ySEqHlU72hP5PCV/YQD
X-Gm-Gg: AZFdTZe12AmW7Mw9KplPgg7YsbapHa3rDeU1ltyhDeYTLuV2OFfstc4R888TxXxJU9C
	LESNq7+MJpj2cVSPjSl/lTG9MY4pEpMa74WjEjv3ld4w/Yft+QAb6WWbuR09MsVD0pP85qGLSjS
	yjRDOcN4qg4M0e+0a6b1VBpo/v/CG6UiQ9S8k5FMhNK70hIYb/7I+2FYPZe74HgXhZSanPoOitb
	JdsxOVeTO0Fss14Lyaf97PWz1qa6yBLRZ3RnzTsxfgB5nEbsCEiwaaJcSwxfXe1twsvY3sEw2mK
	i9vs/8jEYoQySqSgLhePZBCxnIhDJdlBptjYWNY/CAg7NbgCbL+9ZcAJjdChkpQO0L2D94opgJV
	+zofR1I7QpuPj7xbu/CrX0MP0gRq0pZYRsqo+nHlE2AsTCKmxqFx80fcBGQVkf7ZgyUeWrscEG1
	CTigOaq2fjrX//YfKMcU8LJsKaN6xDRjNmNmkCyaeNko6QWCXARmEozmontHYbqVisbqLvA2D/q
	gfnzDWojv1YVuBNGtTyMT+QYbDyzAsabEmoNjbtUQtUedCJSYElnBfG5nsd3Me+jK9BnGL9U39K
	rz+ECr1IJPvetnZas4aXhG4v5DL1FwcE+r9s3EaDIGp7gn0=
X-Received: by 2002:a05:6870:d97:b0:4a7:2baa:8701 with SMTP id 586e51a60fabf-4f1e5050eb4mr969580fac.15.1796685013854;
        Mon, 07 Dec 2026 15:10:13 -0800 (PST)
Received: from ise-boba ([2620:0:e00:550a:eb33:cf13:bb60:3a33])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bfdb1747sm8988738fac.7.2026.12.07.15.10.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 15:10:13 -0800 (PST)
From: Weidong Wang <weidongw@illinois.edu>
To: Brian Masney <masneyb@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] clk: vt8500: Return the error from vtwm_pll_determine_rate()
Date: Mon,  7 Dec 2026 17:10:12 -0600
Message-ID: <20261207231012.479924-1-weidongw@illinois.edu>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <179666745775.22468.11050552498283988273.b4-review@b4>
References: <179666745775.22468.11050552498283988273.b4-review@b4>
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

On Mon, Dec 07, 2026 at 01:17:37PM -0500, Brian Masney wrote:
> I agree with Sashiko that the commit message needs to be updated here.
> Otherwise the fix itself is correct.

Thanks, Brian. v2 with the corrected commit message:
https://lore.kernel.org/all/20261207-kbug-l1923-v2-1-a657839e5e7a@illinois.edu/

Weidong
