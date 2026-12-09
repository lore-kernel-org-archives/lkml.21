Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796819350;
	b=GVATfq5PSdUD3jfCnkHZHx/EaGL4kSm9GWGuIX914QEQLs6L82LA3zk8aNxrMMUMjat3
	 Mq3Kf7jQvbPgidO1x8TBHgjwPSDtZy8OYgTLOHKw4J3SIdULgpstgU+W3bgGRVh6Fhc/J
	 zi+Hz7EOPxiUgrnPSXCY4tnxiMMbEQasBC6/kgqZF+9FspO+Awp2Ps3I1n/AI9G7xc0UQ
	 ExLkYJaN6FLEj+q+KPnNlRJ2IoT3lvw7gNJWbm8FPmZtBMKfZV+F+VMDZtHoFrJ2fGUZS
	 TTWQv64Bnq3SG4+5v43buq1/MaFxaYN90oV5SIqQfuKwyl/p9tGMxW3IRzjuwWViA/Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819350;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
	b=uCo4qKl+i34G6TuKgVhP2LXwScokP1e4RfTTddz0A6UqNWAKV9UsR5Lsu9sWvo8wsN46
	 19+8OvG9SxVuLMwdfaRRMy812VCPa12hTAAa7N7+lOjmZ/HsLmJNolTQCCwFSvFUImHMg
	 S9aqlDBFCnkwpaOCTB424X0gmKIIA6jUxMHujJAGz2m+nO1DO+R/rWoNz3do3y8aG/A8O
	 7dpzt4mbIcSJlSS710OGSoybkIuyJylyC1Zcv5e4yeE7XeMDD+QxtlpdfvVirQISy3Mue
	 Ed4cvKGGj8hHlQSyfNTKQAw9YPJLgQpwHI29Db/fxh/t5lbUBwWxC6kp3WuNV3vZyxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=szeredi.hu;
	spf=pass smtp.mailfrom=szeredi.hu;
	dkim=pass header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YLSghEIj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 048A8606A32D
	for <linux-kernel@vger.kernel.org>; Wed,  9 Dec 2026 12:29:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 048A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=szeredi.hu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=szeredi.hu header.i=@szeredi.hu header.a=rsa-sha256 header.s=google header.b=YLSghEIj
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-55e6287f7ccso7047721cf.2
        for <linux-kernel@vger.kernel.org>; Wed, 09 Dec 2026 04:29:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796819349; cv=none;
        d=google.com; s=arc-20260327;
        b=lzirelxyYFxS6HGHRJOYZiDInQ9segwiYHw6KC7ia9gnUhHXyTZBMJCoYjklVzmUK+
         zHhKvCcF2mbNWh1fYsHQ7eEwyC9ykJ91lo2cQsxmOFLpYhUn4uQnmQo9JVnDyyx1wWiz
         lF3yzQxfwPj0gD5zUZdgHhIyTHeNLZ1VogO0LwJSVEl3X6RfGwlgSHzN+kJSMOKaq/XI
         W3Mj1I18Yi8EJUk4e/usdf2EZhdM6DAIKgfE9Iv6eTJ7fEJRNuttlGOAFc8y3KccAbDS
         jlCKh+0vH6FbGAkiJIhT4S/teYh4yM57qjd6y/w9fYZP2tlyHlCtQ+wlfAhnvcVyy8zq
         KyMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        fh=eFb4wkraeHd7BorzU5BQ0Wz46euoEDsaPEMl88rz3DM=;
        b=ePRIMQVSdEq1HXyaDUZQNTZZ/j7dUu4pDDea0hFJDjcMb1h5Xr/E1+TfFeDroNeefF
         JijY86WQ9qxf6DGO3pfnMLyY7oi72YOUH2a/W0w5DT5+BzotgjWhzQohTMLQkbPpCqN7
         hEew6IrCPWiFtPaq8VtUIJ8rl51xAU+5ZTlYLYdlMdJCpEnnfFSGT2RjO0/jFUh5PSXL
         OEixkJRQ6AHnRkqgqi9QdL9Rx7i+G95Nppy/4AvbgZhOSZuehDS/WQGY9kYcDe9Xj83q
         l01hhdlT51acl9gTtLbh0JV0J79vZjbz3Tu0pPkPFgudoLpazxGN4/u/TCbF70P5PF6r
         zaMA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=szeredi.hu; s=google; t=1796819349; x=1797424149; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        b=YLSghEIjwn8euSpaCR8zPivDot28I3YiEJ9kA5WeYeKo8E2bkatLZuxNuIOchotFpf
         INliQJ+7iiG+n2bYRDuyi5P/kbqjzAhndKZGlFp6iTv2U031v6dBvBB4myMWt6p2mILH
         A9yvle+oHfTxobhg/TrER5AG1ytKCzNKiuF/8=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819349; x=1797424149;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AaSRbscDjrasTZmJx08fKc6JQbu5qy+r65TJZwKDETY=;
        b=X/IQAf8zbPNiqepSoC/UbBYUrFrG2d/hoU1vFe2D9Nt5UCIDG2mp/mPGdi/iNFyk7l
         OrJcAxNEmQdKYboty0O2/4eGBrFd0B3D2aGP2Sw4z41EdfPSsbIZ9W77WT5tPz755I+L
         5tXnUQR3ZY5B8B6/SeCe5zqhRaiFwY5nFpoYSAdjWZaG+pGQ4X7ZuipvTo7BYYivESXm
         lN4m+4WMdh6x+B4cEeTartSxRPQ2DPdFnsyUzwAtWWZ/ESOA7TJDNdTWrqngZTLXhPg2
         Pdkdiw+sWqgbnvwNHD2iNQNUdV+6GQiUQX60bJDalm8xdmfyUY+FIHpfo3ubyMYDq3+R
         EIvg==
X-Forwarded-Encrypted: i=1; AL+hErHQzinfkR8nd+rUxzYwJXqEnBg5OsMpA9Bzm0o+Gf8/7dYXqFiDT1iIerdhZjgzEjI5GmCtwjg//gAPrZM=@vger.kernel.org
X-Gm-Message-State: APuU4Z8AEruwvKVzeN18c/G/gp9PkRE8DGSRMlscDBcfTjvhJ/vU7FTD
	BPsslZ3jS+wX+EpzOEHCS9M5qSnSE1ZCH5uDCOQ6DEdMEk3lnTZdJ4s9JXVPkXemcLsiRaJsh12
	0+BOEEiepUkP2PUSkif4jjkSKfHNaGJSJCzj9hEBttA==
X-Gm-Gg: AZFdTZcl2G5jYPm/LaZzqAuaNbCofEptcf4bcP/rn7vSs3G6psHMcU4FTc8tAfh88tL
	xS9rA4G1yDxKWgXxnUAT9P194Z9WOi/qLpaaMXyMCXQIn8ijnAAbqzG6CHgVEWyyFP4bXLlERaE
	bLT45dNLMoFQd6i5e/uGE41+4nH8jtVaNu8n55S96Z8OAhevENkv2cM5/J5iReFpMSpGC9tb5dh
	t18in63oSOGoqslD2tAMwLbwUdlmatkLTBa6huscHUE3YLGX7tiUeihfzzIS6dxpG8rCvKLutXg
	rg+YompJeUqvAQczO9HshU0/t8eqDAo9EsKmKO5zLitVOKQ9JUqDBNOUcxYBoggXuZXqW014C8J
	a6NDYwL72UcMXbsfvH3/HbrILWUfVQjuVamN8hUIRJ8YVgTXzn1YqD9wxp7LasWQLFQrYOCU=
X-Received: by 2002:a05:622a:314:b0:55d:8486:afe with SMTP id
 d75a77b69052e-55e7da7f294mr30212091cf.74.1796819348835; Wed, 09 Dec 2026
 04:29:08 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
In-Reply-To: <20260914-fuse-cache-no-ioctl-v1-1-70a05053ef0f@gmail.com>
From: Miklos Szeredi <miklos@szeredi.hu>
Date: Wed, 9 Dec 2026 13:28:57 +0100
X-Gm-Features: Aa3M54pIZFHNrG_se7k-jKFjvdv566O6tAZkC1WgidScz_14njZRf8syBOIyYsQ
Message-ID: <CAJfpeguunDYzrENrRKFQpMU8gN=5uat-F-YeQt+Y++RJEUmc8A@mail.gmail.com>
Subject: Re: [PATCH] fuse: Cache unsupported ioctl requests
To: Stanislav Kinsburskii <skinsburskii@gmail.com>
Cc: fuse-devel@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Robet Byrnes <byrnes@wildpumpkin.net>
Content-Type: text/plain; charset="UTF-8"

On Mon, 14 Sept 2026 at 20:37, Stanislav Kinsburskii
<skinsburskii@gmail.com> wrote:
>
> A server that does not implement FUSE_IOCTL returns -ENOSYS for each
> request. Cache this response on the connection and return -ENOTTY for
> subsequent ioctl requests without contacting the server.
>
> Only cache request-level -ENOSYS. Errors in fuse_ioctl_out.result apply
> to individual commands and must not disable ioctl support for the
> connection.

Regression if server returns ENOSYS on some ioctl cmd but success on
other. This needs to be mentioned in the patch header.

I think we should take that small risk and revert if a regression is reported.

Applied, thanks.


Miklos
