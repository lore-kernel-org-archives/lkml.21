Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798886828;
	b=c5kutTNqrJV/18sPkAebBO0I7wLdP3pWkcB304O/D1eV1Bu6iykndRE0mtoiM54RUomJ
	 nbhsRa6vNpHOYbha841sTx91o+vQp5W/azJmET2o1Ae1EwGlDWOAyO3lX2s/C2HxRQzNQ
	 Tevf/RuLXbM2nD4UfhY6YgaeRVbcM2Dli9bJoNB5t7KMrqqarx8um0wHDlQB1daSdsd6B
	 h9mJKLNK9ty4or4VQQlBdVdknDjZX2QSnPK0bpcubAS78cnD817NTyRKRh5KSK022uPVe
	 Al1BmvfxOeaCZLJCct6m63zGde16wrhgiaqTVqTbd2iTvQZNQJSgNXVUn43NFS0tDyA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798886828;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
	b=joLdPtNJfngLeAIMxzP6QgtD38nsXd4RsKBBFa9cGUI+p6mUqLSxyPYj/qZAgSg19YFo
	 s5l12xWYQdsG69BMMIJ9v/JLyeY79GzFahzR7mE8atO78w7D5hoe0IsvAk6j3KY0P0R7Z
	 RtzYoWF+pEc0mFa21uF2lAKBpf/q4KtJDrsNju2a5TOzhd3ALERCkknNJpI8oh50ZZ1K/
	 +YSIghYI1Bv+4kWHWqkG5S4A0W26eEcOZaYmv1UBb3sNDtKgfoc7HkkjtdeAllqgQBFnt
	 oyaVBKCEXsjMVv+qu4T4v3XuVvqb11DE0qZtFET4U6XFQ0N3NOwNaKNQ3Dhm4YaK4jQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aNUtIPyk;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b="gcyZm/0D";
	arc=pass header.oldest-pass=0 smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4307A606A31F
	for <linux-kernel@vger.kernel.org>; Sat,  2 Jan 2027 10:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4307A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=aNUtIPyk;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=gcyZm/0D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798886827;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
	b=aNUtIPykkDam76Mc5SFQ66KmfF/KhmZFYrm8/ePkFzfW7qTMdKYtbjbDzJiX+e9Kni8fJI
	vHeCgk9qhlSxm4TUqaBfwxey+Xx4p86Rn/8vSam1aejEpZRC0bpN87V/m2NLDNYGsNTcUQ
	rc7bPw7hIrmac9lpz9+Ykamu93PAn8w=
Received: from mail-lj1-f197.google.com (mail-lj1-f197.google.com
 [209.85.208.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-680-XgiIGyNSOTigrBjv6wM1Cg-1; Sat, 2 Jan 2027 10:47:05 +0000
X-MC-Unique: XgiIGyNSOTigrBjv6wM1Cg-1
X-Mimecast-MFC-AGG-ID: XgiIGyNSOTigrBjv6wM1Cg_1798886824
Received: by mail-lj1-f197.google.com with SMTP id 38308e7fff4ca-3c7f2cd3bc4so12652041fa.2
        for <linux-kernel@vger.kernel.org>; Sat, 02 Jan 2027 02:47:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798886824; cv=none;
        d=google.com; s=arc-20260327;
        b=Y6bADatcCjK4UDJ4pAFWT0cx76TQUsxSYzap5ARgydubY1ArW3ma7YV1WWKSsGwEqr
         HmKkuiwEOfOXdEC9qc4ZNgkT57dvCfXkutOE7bkVGlC01JWiFwjrYFL8w28HfI6M3wwW
         dWKSmY1uX84b3WzroZkkQqsFQ/Hv6QEuMHp4gaYnGGXIkL7FO/nMTkuh7Og975pE/jSj
         dBdYH323L/akVdRtuWsQfr+CxJVnxN9efoQRDRTKbx5qTxb+2lxguzJpwrE5IvjePKyt
         R04a8utWn63wvTeeQ7jd5xP+h9+yJS/hHynNSgXP9honNiLMf/RJv/PPOMcjtReGv2dV
         gTIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
        fh=O3FokzQ/BqWWPJieBFUfp+0WntTS8JyLh2gZyIQqzqw=;
        b=o7Krni9wwd7fxLM4DdSegfuRnPtatGXxA9nLiHERQT0i/O7smYh+Vtffi12pgpDmHK
         rtPUVrCCmNbzUB24Zc+2QS1pensX625/7xVtg1IROAoef3Sl0YITp3KgottcPRx4gHan
         kvdQoZkqs19saizG23KNbiTjDxSnCBYYFX28UP0LKPY1AII4FSYjX1emEjDoN/fiW7ws
         ppWqVU78T2w7Vtqzp44Uzmwevhk9vgdwIguPyvY07XJuYZns5yTao4j6hL20sTlt2JC1
         zJex9UdN+9qooj+8BedD2EOTmNuwR7X/JZtxOxiI+F5TTcbsBBfgzaUcoaaV3JkJFW64
         +Wwg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1798886824; x=1799491624; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
        b=gcyZm/0D6tuMvpLjOmKhrGqJy1O0q64OdlvhG7QaCw7jCqVuWfksr4xTzZXTcyvt30
         RGCFqiP7MR7YOLTcTI1gMy8TrncVrADzkdeMxc0fKr0PEld2YdcPGCt1iDXpaLncWWok
         XWP/r0NE5Q+lBIwm1UEzHnu5vaI90kDoglFho84gsoKZdeXYHPTu9lcECiiMTNz9AZH3
         AsDrYdnfc8heyWCQK33MRvIS6HVIFEl92YKfvhBNVdcYnNBq9HiS3XO4IV2IehaoUHmP
         3sSvD2mqG+qdp5Z2kq36okkiT6/FTsvbaGD/MoW4qvve09zWBx6p1K8PKBawzf4GbdmM
         tFOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798886824; x=1799491624;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M+ZvG93eE15aJvZqdHwf50pHMSwqmGxuS5EVzAhkfCU=;
        b=lcUEbZVwq2TqBYPUfp6BvnJixsIOqUlViqW1Z8mjwJbOhrTEyC1ryT7cBV35KeZAgd
         EMsAzw75ACJ3G9OOusiHLJqxrCbDhRtcizkJOU8NPCJRDGs9vpBuYRe4UNCEB6k+OVSa
         bTZEgbqsXJSLy3Fzb5YsK63hkE9Z79YSwPlH8Mt9BU2IctvWeNcB+rd7g1oV0mKqlakR
         j11agkk7va6v7EW3UneBYSocgK+/b2CwcVxZdfPiZFCb+PHX1b/1vBkRBKAp+8C0qOoN
         pL7zCFwIllpOVrQpMIjpDrnCDFtvLiFjx4ujBGssa/4RogMvNbOko3lyArcuFeD8cN9N
         ui6g==
X-Forwarded-Encrypted: i=1; AL+hErGFJDBlZ2QABqhY3HrY7p5Y/9iogVa8icnNJP6GfDF4Zs9vuhZhGbM9ycq2YmriwPA1w1MyweED4BWUQnk=@vger.kernel.org
X-Gm-Message-State: AB4q+uE9qk0IjuEoV+K//nURBEVY0fOs0dxIcCYUkP+lNOQySfvOcwRA
	sQARCAY72zzpcYHEizrVlYu25wxa0MLe5i+o9Qu1I4NPNbMY7y6yq62DiL/UOJSxSFtT7m4LNAQ
	sh66puH6MX6BhojqEj2i1cqlblqVWDJKSEtCH3eyAoGCIYqfKYD/xEyDMb+Zu4FnsvRSWgSLVYz
	Mik51HQk5rjkGVSJo9JSzA1sHXhakMEdX5aJVmJomA
X-Gm-Gg: AZFdTZfsyJC7mHsPByekFtHhl6YSJBfCUIDSV9YxboeJQ+uILIu44RBuOONB0RIE6Hs
	9P08ep0HYwBHkfBwsyfFl1ZBBx8hZfv5rWA0OmaXtY1wcCaRz4VCBB5NW/zyz2U6rDF8HAyqtYr
	hKkjbch80kTJMT1xjaEtQyypsqITmIaG2koy3qyPiCA2jQevGTxEHXKdhj1o/4rCV0A1lBZWwnO
	i1VmPXF7xtG47Amorj4eHULoZfa9Tg484xkl+lRTIyoGayAjCDVuAtMa/npymZn2La5U8f0Imuh
	IQYohly0iNU5Mzqf
X-Received: by 2002:a05:6512:3c8f:b0:5c5:6ee5:f1d1 with SMTP id 2adb3069b0e04-5c5a3d06a94mr7392859e87.43.1798886824305;
        Sat, 02 Jan 2027 02:47:04 -0800 (PST)
X-Received: by 2002:a05:6512:3c8f:b0:5c5:6ee5:f1d1 with SMTP id
 2adb3069b0e04-5c5a3d06a94mr7392855e87.43.1798886823866; Sat, 02 Jan 2027
 02:47:03 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
In-Reply-To: <20261215-b4-gfs2-quota-hash-v1-1-cbfa3c30a880@bacik.io>
From: Andreas Gruenbacher <agruenba@redhat.com>
Date: Sat, 2 Jan 2027 11:46:52 +0100
X-Gm-Features: Aa3M54rdOtbJLXopoKUmqNTDf0gID09ODETayxZc2RztEo64LnNw6EyeC-BDMtc
Message-ID: <CAHc6FU5JrF+SnCPkup8io7t0JkONk0NenoTovDtMmST1gURM+w@mail.gmail.com>
Subject: Re: [PATCH] gfs2: hash the quota id instead of struct kqid
To: Josef Bacik <josef@bacik.io>
Cc: Alexander Mikhalitsyn <alex@amutable.com>, gfs2@lists.linux.dev, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, 16 Dec 2026 at 21:23, Josef Bacik <josef@bacik.io> wrote:
> gfs2_qd_hash() hashes all the bytes of struct kqid.  That only works
> because it doesn't have any padding.  If somebody makes kuid_t bigger,
> there'd be padding, and the same id could end up in different buckets.
>
> Hash the id and the type instead.  No functional change.
>
> Signed-off-by: Josef Bacik <josef@bacik.io>
> ---
>  fs/gfs2/quota.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>
> diff --git a/fs/gfs2/quota.c b/fs/gfs2/quota.c
> index b2984fb7b35c3..ade7e341be3fb 100644
> --- a/fs/gfs2/quota.c
> +++ b/fs/gfs2/quota.c
> @@ -88,7 +88,7 @@ static unsigned int gfs2_qd_hash(const struct gfs2_sbd *sdp,
>         unsigned int h;
>
>         h = jhash(&sdp, sizeof(struct gfs2_sbd *), 0);
> -       h = jhash(&qid, sizeof(struct kqid), h);
> +       h = jhash_2words(from_kqid(&init_user_ns, qid), qid.type, h);
>
>         return h & GFS2_QD_HASH_MASK;
>  }
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261215-b4-gfs2-quota-hash-1ce700f487af
>

Applied, thanks.

Andreas
