Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797675878;
	b=hRYdnvfEvFIIcRKS2zj9EttT5lPKHapAVMqpM9qYo028r5rFVmQv3kOQjuUqY33STpBj
	 MQKSbTzGYRaGX+giStRhx2aKz9UurtBe0dlrTNhOK4YYSwGCzCUH7gesybirw7qm16Hzq
	 c5FoqPfD37Tddu75XY9jBwYK/biycKdj0fX5QUGjOEI0sg1Lhbeexsvl+f1s4LLiHVuTo
	 O+YEhc0R8oziTuCGoPagxDrrcrcjKOejIGgROJTo0ttePuFjE70shvu0QCBLLLip9cjpX
	 W+W8fRE4eSEDbe5MRUsBb+QVaK64Kl1aJR3kIReQq91drSzwMn3rHd6YC01oaGm/MVw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675878;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
	b=xkDLo+FgGRnwo86SO2gGkuHm3R8mke6Dq/zSgy1V/CGz9eogv7ysF0B/njrRFJ/WenlA
	 GNtaR6Mlbwjj+U8IkLavehruUao7rlxyGCYezcPJTP02kJJZUHeD6Wtcv95oceDwBHJoM
	 b4qPqz3PNPFiN462yHWsegKKFhYDrJWbdjYTghewVgKOLShvQPw3YFB3ZerwJOZ3Ct3Rg
	 ndDRBUeyU4GPzlC0/iVtVMtX/DZkwZZGKbkVnlH+eGSjcCK4+Q5nYDtp5/I5PfrVW+aC9
	 Ym0V/NqL/v87gPwwaLBT65sYW+zYj51+mtLHxhM4tPiaNW1hvUVRAZ6bwShLun5GzeQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.138
Received: from mail-yx2-f10.google.com (mail-yx2-f10.google.com [74.125.224.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C052606A331
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:24:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5C052606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=efLNfrvL
Received: by mail-yx2-f10.google.com with SMTP id 956f58d0204a3-681df432936so48998d50.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:24:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797675877; cv=none;
        d=google.com; s=arc-20260327;
        b=bEhYmfC9rGWPYLJXb6ueiHjxnDkfKd86E+4U+Vy+iYrDhgHfkN5/D8AMqM9efZ6ail
         zGt3SC/auXeURAL0MmgihkJvVh/WNCfBR+1gqxzDyo7p8aqQ+syaA5KlX8SQfGcAa8BQ
         3/J3VRcejG5iGfokKcA9YV8TLgD5sRvzqSYyyCOvuhbe3tSHYKkANNi8MWHDxXBTpixe
         sthRxCG3gFE8IyibAGgSyiBPOnbP9DF/JBnbKvrm+zpXB4WEYLuABoJaJizVi4F1YvXz
         j9wcd5hD34chvF10dLKRs2Xq49/k05qZynkOHzYMBeg0sj1UoYOuNMlYZbriPoFOuNyq
         xDng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        fh=HqtASN3Rt8eDAUfuw1NDNFrimSXp9SkHRO5vyhV6QKI=;
        b=CCMYB/hnHkVi2yrELXgpKW8Al+ewEOdK3iMQT8OIKShuszMutr8SVnAL2TB2jwCNPX
         bvkhsEEZ6Tu5mlaR8WDukOt33yIQPj7PTusZ0QpD/7JR5iqCwzaRhvPYjB29YTJGjuC6
         QYzDA9df951mpVSFya7/sS7h0uJF9JJvDf1uK+kvqxC5ycY3okUUsZ6NHBuLa//n8RBq
         Kr/1YJ0YUixQ2GvEMvm+NzfEiggX8lCnSTy8tpiT842EBST3ubHpd1r2VRsP8X+Gb02f
         o/oDuQFkTRmLsK/VOTS8kDDFWuNKB5u/n0V6FW7hBc6r6CqKzbXybLyHR48NL4Wtxzoc
         RSlQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797675877; x=1798280677; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=efLNfrvLhTt7/2GAWMEwLVOVeq7FbSsw5zGDSHXQv9C2l6j4rYupiaowV733fn/a9z
         OXrtdnbugJAtXJelmlspQbLA3AvXtBtR/FQF1pjiTAATLicYl+KGJPIRTMg1IeaVIB5A
         V+h5cHt2ai+JZxMr6FkhQCzEvPH8qtEE3fVWbX0ca4LKPTQjn+7DMTMyH/UBjjf0h7Ol
         Z5nmaA4YZsJUcRh2/vSgwDEiN029kTSxw99s7NPjEYID6UXupArlXX4dQNnMH78J8Wpj
         DCvTFrbRvY8v4v7t7cVez/5nqAe+UfK9OUnaE7dnOz9RBA+y804RgTMgIxIRcLisgj0S
         FnPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797675877; x=1798280677;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H67LSMG0Ud/RyGc6WwDx2Ifz9bz0+H3NR9HhUC1IewY=;
        b=hD46cBokL1ovqG19RtEsS2Ew9NDkBhVMz6et2wMXZQUwoIRAPZnOXlYXbXIe+Bh1py
         48a+sxH8GLkRIQLiCIc/MDRqb5h/ZYG/xy2JsNRiQfK66oMdTaG/ddQ7aiCBqwSbsaWi
         y898DLNhMMNCCD2c53rIQTky5xlrIvibfoFebjYdQf6U6+MFyG/UhzEdH4mSWzY7t6se
         6cmDQXDEbcdDsEBfa+zEk58ONVjrvsJEjox6u4Lj3uzGbU+dsWEDMcX2Wyzr47GlV7pS
         o5nljPOakiGhvpB0ysScvfr179sDu8DcAwr51VChFoUIxah0iSo0TYsPnRCK4m+HNEaq
         swsw==
X-Forwarded-Encrypted: i=1; AL+hErEKuVnCiQ9IxcGUfUKkGgPnQJSSofEkVMEwaHIj4GJ5PlwUYn7zSnthUMHWW4Y0MIWzg2ORLZM25gscWqA=@vger.kernel.org
X-Gm-Message-State: AB4q+uFBK3rTe2Ib4wz98X2cyFLaVObayXtkecW9AbVshA+vFSuAgYas
	k/mpvJi1YzvmZXVShn4e1q//wl+L/U36/uNMXYG/PNntlW7MYs6rFY22Cx7yvWicEEsmV3yF7kh
	4gQHn9VVgr4zJ0kG+WvODAuf+fPBRG9Y=
X-Gm-Gg: AZFdTZfZHpj+pkcoWuDOjE4xiDlyiGvU9bp62Vd5nDAaWHq2HQw1sO1Sp1A8DHF56iS
	/U84OnNGe4eqW81NsQRpJabGnqCTFc1wkBLKHYBU8i0ywJL6glZ9fd7SWkJh8HCTSWteDkpRy0d
	jYnZ6YWAs7h8jNY7zKjv85/2ix3HRUOCExEnbqqj/OfCQdwOVaqZp0vpvNsA81ku6o0pRVncnyR
	KH52WTQDajULJFwXEPP1/zZBKkuxs+v110D8GvbdF5yi8rNbSKOBbA37IxQQqJj4W2QZ+cSOei3
	euuymnOsPjaEqkb6hkLsaJlAdNo9LvVG4mBrSqoEE8ue/PaawFGMnKGOZDiocEfYfebDAirSEKQ
	fuxHIkhIEvh3FFtfAuj6sVOGl9KN9jSYGuc+KzomhSaWFYABVeuFRAD5ziKo=
X-Received: by 2002:a05:690c:6893:b0:8b8:dda7:98e4 with SMTP id
 00721157ae682-8b8e4e91dd2mr4125707b3.64.1797675877304; Sat, 19 Dec 2026
 02:24:37 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261219044318.3905191-1-l1za0.sec@gmail.com> <20261219061005.GC989762@ZenIV>
In-Reply-To: <20261219061005.GC989762@ZenIV>
From: Li Zao <l1za0.sec@gmail.com>
Date: Sat, 19 Dec 2026 18:24:23 +0800
X-Gm-Features: Aa3M54pf4ofRvKRW75XZRsXjv2O8DEI6Am67js3Cb65fXoz39zJ1XvLupOS05ak
Message-ID: <CAAwbnpefqAf0irumN9VbZEitGeNv4-p+1x3i9pg-XbTdhLKTqw@mail.gmail.com>
Subject: Re: [PATCH] fs: defer filesystem inode freeing after initialization failure
To: Al Viro <viro@zeniv.linux.org.uk>
Cc: brauner@kernel.org, jack@suse.cz, rostedt@goodmis.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Yihe Zhang <l1zao@zju.edu.cn>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 19, 2026 at 2:10=E2=80=AFPM Al Viro <viro@zeniv.linux.org.uk> w=
rote:
> Nice catch - normal use of RCU-delayed freeing is for access from VFS dat=
a
> structures, but filesystem might, indeed, use it for its private stuff as=
 well.
>
> Said that, I'm not sure that making that thing conditional is worth the
> trouble - we are, by definition on a slow path; securite_inode_alloc()
> has just failed on us, so avoiding call_rcu() in that case is of dubious
> use.   And I'd rather avoid breeding slightly differing variants of the
> same logics, especially with ->free_inode checks in the mix.  With uncond=
itional
> call_rcu() it becomes identical to the tail of destroy_inode(); I'm not s=
aying
> that we should factor those into a common helper, but...

Thanks for the review.

Agreed. Unconditionally using call_rcu() is simpler and keeps the
error path consistent with destroy_inode(). I'll update the patch
accordingly.

Thanks,
Haocheng
