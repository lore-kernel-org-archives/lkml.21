Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796774647;
	b=vjErW4YOXphRT0fxRt8/nPQdW8WAKOQTWZF4eVw6Cndf+Tdsq8GLLbrz2/aBMa7etwqZ
	 FBPB9CZyVesZduVcKz9PuDR0eot3ynx6MiyVvZcC/C5wizloN3OaxIfI/3jg6HF3rense
	 stVrHI+DIwwZ3GhH7O/uVZcNjlNm2Rhy2OI2WA7breRya0rTGUXBjzwVaZtXKj2ZbWNTo
	 m6hhpv9iFlNIW4+UATvW4OlIOI2Mw6CFtGrUIKkZgRHjbIhSsb4NfpMq1DUiD9SmyK2/g
	 6zLbgB/OqxvH9+pzHO8VtuylXtYlHY5H5uI+meJQ1eRZYsdo0iINckbJgM7K6J/lHhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796774647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
	b=nloM0h1xLblnmmd6/3Zmu4fR+v0CISt0w1rYoq2xLKIs8Nlk0SbYep8eM0zJP7LyCxou
	 Zoojn3Hofuq++lQAt28ydfNYqEJGuEMP73ZGVzN0WojTVzWMKap7JYfo9U1Ll4xRKXofH
	 Pjj7CE/zFoStzqz/9QfMFQranIgp/urUp5zbQE25MdNTx5c2kDM+jeI7cNomzmWIRPzCh
	 WMRfh82omIrmgXk2cMfVrn7np3ikjIiO/yXU0eEE78H3uWlgiiekS6Dpe9dS5YG2IBVzH
	 q7ATU5af1EZOF8aglLZ9uOolFXBKzb1You8RGV2l8NOpO5uxgZmS0pfKvOgzsdJ8dww==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D43AA606A31D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 00:04:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D43AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=L+PVR4w4
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e18dfa8957so313654b3a.3
        for <linux-kernel@vger.kernel.org>; Tue, 08 Dec 2026 16:04:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796774646; cv=none;
        d=google.com; s=arc-20260327;
        b=iXMvdmSGyB/rsntBFuUO5//X53iJchPR3QnHDDASy8QWg03u+kUaYC2q8JJMw4xpQG
         C44UTq3x+jzCJZ55tx0uIQ2cEI5uBIC+1h8s52GdhBsJG3tUzpAc43BjrL3lm6Jyj0Zc
         84U5NZ+yhCRY0yPI1SRTbOlFsKg0yxxyQGF6M9XtIUNU9JoaNVwwbnYyUrkkZKM3nW+j
         KP+ywYDKIm8ParRMsAjFdbxwVPiyF2EkP8srJ+XsVSGaDM9MmbOnfU2kMqjWUUtRH3lZ
         EdGKgyWV3l7ylW+4TKqibsnc87ok91j9/uvd+lZ2m4rNaHcvqRm5/HKTKLQnq+hw9oKP
         tn6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        fh=G3klAtwRHpCIMeMyylF8BwHX7TjEuOqs7BLXmrKIPMQ=;
        b=Ba2Q1x6lmG61oSieuZO/TduXSpWkNztLObXCw3fcvAh1sU6OtcSWEN+J5vnbCiLb4J
         vmUJYepPWalV17HJJfweIuiTpMKDs/D+bUs9SeXZg1fQQpUkTr65k8sMIXeTEOsAB5tV
         EW98S1l1h0jNntPvKoTFLFzWb2Kdsi6W3Jhtbbqd7qwk1ndS0A8IrhZcB+9z4zpBkdB7
         GlYHsF7fj63EoiZdyRoWcRYs/MVjUhOcyrqA3IpwK3dF7ZQeGFLHL0ZFusNkh5LXPPms
         bKVLAymIEvu6inyVg1aQmAOZfMKCKD8s7v2WMJMnOsWMPZXAkiY71bipYwUrHZR8aIwn
         Phow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796774646; x=1797379446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=L+PVR4w4ZsRUxy2Ph5xaanzy8XlVNwxBTtAWlpXuwpZc9eHkjQnKMwH+/TjaNkK8ZE
         4rvnCcOtIb1LSb3LrqXJDLejOj7JzDMcyiChA7WcKXe2sbOCnnIJTkO0O0UsT0sTTg8q
         O0zOEp5OxjAcTLfB5yXIHsApBBkMkIGfOEsLw7of0lBsRH/+GxFVHFjf/Ab8cCaMoTqr
         0T5pwbe4fXQXY9j7ApQ0ps69sn9EdkXW1XJOZ6ENVwdraOltwzTWu619nRjPolhhOeny
         UFUbz/fZ22qS1WzL75BfsMgLclbn8qdEUrl8/3zutlWrO7rFQ8c95H43sti6XaAuwfh1
         NgAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796774646; x=1797379446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=JvjHdv38J5YAsnGpiHxOH8GKgjrNxEXhKpPnH7FarEY=;
        b=beSjWH24QOAIrj48We+YH7RlggNH0gnITcjRlkOPdedarFc+2e3o7KflE12ipC7hsS
         AYVFgpXP6O4ZdICefdEpqjE/uA0l2O6k6V5ugl6/hqzyHsJyMJGpidYDSXuDFUX04E3V
         E0PFvDuu1B/upc++TUNrnXP0RR6mah5Bd2qQLw5Z07j7SV8THEQA9ZtruP2gw2JuELE4
         Lk3EQxz8MYcLZWZ0+5XTmJM9/aQNrNNNY1RzKQxxcIVxFmS0SlU8MmdqD7QRGMJbQPA5
         g7DmnpMdwpZ0RqLebzySAw/Ot2k1kcgnitxgbonJ/esUMEyBQ0db6e/awp4GxBYsQyaB
         +ZGw==
X-Forwarded-Encrypted: i=1; AL+hErEola40EOXsFM/xe3V/9MBd0r/Q31mKJYeePQ7KTPi6FHsw30S2TBLiL4iJz26B7yEpM9gA90a91KZcVZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGct1JF+mznmAWdBbtATZvUq8r4bFyrhWkEYGs38jN+D0KI3k/E
	KaTF+mW3srpJLQA40raAQxY/KPdg385dyWCrAI/QbAJouf9KvRvzpTzvjslzg6XV3Xvl/nY8rfD
	pDAvGI7/8Kj/ebZMNdwZscmP6KrBK87+eSwns7mMYIAi5lDJpHNtA1w==
X-Gm-Gg: AZFdTZe4D+DFU7DFGKmd0xQxmBL60OvjBPUq96lXOgMXsqhF0On3EY7pBIssJIlFSON
	u5YnC9WjbNaIwlVbrv1kQNoBZrBSckp5Gt89gamT8W4etBv88x3KY9dpuTY3Ch3rQkeQk2Ot5W9
	5Fxd3gz7RJAs4y33z2iiVeL8eeJsX4AQWLEQuETqj3loSPkOSPJwZq+1iKtNkM7fyGAzPw+jKA0
	OFLH+imYA3+uAwkWQx6oZ1oQLLPRwoQPcVWqyi4bbMNDTOgA6sl8D07zW5tZeCf9MWcB7R7mpn2
	8agTTzogBOA2/UflxnRdUWho8JWgss827ugxcNMZs0WKO/0bkMW7mxbPVxohU7aoSwAC6avmMWz
	KBb57M5pvWgc5j9pMkLpV+/j8Ybro76q1WrGyDIzmJWCCCrYHFmftc+pPJ4dlJeUIkZyzXLvaSe
	yO9ginyQiVSfuAMw==
X-Received: by 2002:a17:90b:6cf:b0:3ab:be66:ddbe with SMTP id
 98e67ed59e1d1-3b86f5050d7mr1251418a91.28.1796774646093; Tue, 08 Dec 2026
 16:04:06 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <481c20b898f003247763475ef417c321@paul-moore.com> <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
In-Reply-To: <20261121100832.499-1-drifabdelmalekmohamedsaid@gmail.com>
From: Paul Moore <paul@paul-moore.com>
Date: Tue, 8 Dec 2026 19:03:54 -0500
X-Gm-Features: Aa3M54oyTigGPqYqGkAvZQs9w7bWETqnj7zAD24luJSJ8XQOgjpzimzKh-7eP7M
Message-ID: <CAHC9VhQJKMfiy6FnFqqviHGcukAguqTW7aytJYk_nuesHZpTYQ@mail.gmail.com>
Subject: Re: [PATCH v2] lsm: don't call d_path() when current->fs is NULL
To: Drif Abdelmalek Mohamed Said <drifabdelmalekmohamedsaid@gmail.com>
Cc: jmorris@namei.org, serge@hallyn.com, linux-security-module@vger.kernel.org, 
	linux-fsdevel@vger.kernel.org, linux-kernel@vger.kernel.org, 
	sashiko-bot@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 21, 2026 at 5:08=E2=80=AFAM Drif Abdelmalek Mohamed Said
<drifabdelmalekmohamedsaid@gmail.com> wrote:
>
> Hello Paul,
> Thanks for the reply,
>
> >  static void audit_log_lsm_path(ab, inode, path)
> >  {
> >    if (current->fs)
> >      audit_log_d_path(...);
> >    else if (inode)
> >      audit_log_lsm_inode(ab, inode)
> >    else
> >      audit_log_format(ab, " path=3D?");
> >  }
>
> I got your intention in your v1's reply, but i think that changes the cur=
rent behaviour,
> if current->fs is not NULL, then this would only log path, without inode,=
 whereas current
> code for example here:
>
> case LSM_AUDIT_DATA_PATH: {
>         struct inode *inode;
>
>         audit_log_d_path(ab, " path=3D", &a->u.path);
>
>         inode =3D d_backing_inode(a->u.path.dentry);
>         if (inode) {
>                 audit_log_format(ab, " dev=3D");
>                 audit_log_untrustedstring(ab, inode->i_sb->s_id);
>                 audit_log_format(ab, " ino=3D%llu", inode->i_ino);
>         }
>         break;
> }
>
> if path is logged, and most probably also inode, and your suggested chang=
e only logs one of them,
> Is that intentional, or am i not getting something right?

Nope, you got it right, I got it wrong, my apologies for the noise :)

I just merged your v2 patch into lsm/stable-7.4 and I'll send that up
to Linus after it has had some time in linux-next.  Thanks!

--=20
paul-moore.com
