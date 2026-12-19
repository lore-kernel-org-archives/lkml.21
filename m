Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797677104;
	b=Pm1G0gbED2vtp4LSmJtOpVTEZiftOoYr5gwC0HKSOdnspG8pOljGM/OPwAuaPpErWeKY
	 nQwXvNCNm2ZViNagm6R6tKM8Sn0z6+Wwz0HAVz0MH06TsJ1p0aS6MsMW8GUX4JIUoKIkH
	 /eDp89D/N4+YVKU9vl/z8ZP9+bWL1xuF0TcG9oIbuEYg4ySJUxWanRUoaSfA6FEFrinhl
	 YFPs3BhBCgxV1WKm0OtssuOGjr+iFTd8kxNf3iqy0KaIsUfTRIE93gnyDb+1PJdoCad8C
	 03905cwklq2GYy2YLFAKxzCogzlgUc4ebPhLwiD0MK3Kud0ifirNcU6cFb+v8nQUU9g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797677104;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
	b=Pu18U4f/IF2BsVVlkR/KkDO4WjNrDJiUqoVcQwEWcK60H7h9fO2NP4+k3PKUTD8oZqX+
	 mJ0AM3UI1LGEYoZsz6gbJIlMvS/9CeMxZN6Jtut1LJO3cJZ9f/Wk7clLPc5pcdiXVYbG5
	 ryO6v+fZfSwmM1ecJH53qMbi55Pt7vdctzwcVWkkAsB+Yvrkg39zuL3vRgvgzut9As1bJ
	 zbkbQGnONtRSMLIDyeRql9wgVk+D3Oa8ehsSxZ9Jak21dZkC7lRbs5lQ6nggG2MfQbnnL
	 gCH/gdrRP3XS0YgmEhB5+uP0hWiLy0n0uEIPtQzMzmmC4fr1bsFn1aCK/+sRMpYSLJA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miDAdxee;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B715606A32F
	for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 10:45:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B715606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=miDAdxee
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6c8208ceb8dso3842152a12.1
        for <linux-kernel@vger.kernel.org>; Sat, 19 Dec 2026 02:45:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797677102; cv=none;
        d=google.com; s=arc-20260327;
        b=gwezuLbVrLAo89pZpGOou5hZUSvjOzx4rfrdQjcFOoZMvzae3dijUY38oZtpj1Bfuj
         4RSjFvj62+tvIHr2EHw+QGsh2YJsDAjOaIBZn2pdaeTFgxDYQSWLHFRRnjeyCRc++JOf
         fH9r5DmhBVBchCzPGHT8cBkbfe8gEBUFk0PAGNVQE4V2Id7fY0FoljTUjYDrTezQqOEi
         jW0d66bdNUTjzZ+BCZ6g7fIzNmiCBdHkTIa/uP+Ct4tCOvgpQCLssD6ATtu9y+LPWtdE
         82oti6RHbU5z6C4eKQm/xvFYPn8BDJqgv0n6+EMkBMbAC+w0FeedHwqhR6IKiFX/5Dqg
         7g/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        fh=tXkKW4zhJadXQiNowvS5JoaKbPODZ4OSJYMdQAWjyho=;
        b=UAuairtJu2F06C5tgeatl0xF+y4gMGy0QWGnUXKUi6lC9FwbLE8rokTrgdUYatSWuD
         4g/avim0xbDu3WWl+Y8jpqKtYkeI3JiMPIi5GO8rZBkJMEWkUhqdiWC0swM7MsXxLVwo
         BEupqLUnJGAdRUoeA3tJepIWPUsbN+Mk6dBYe/OWcumZQl/QdWSH2crXxEsdbc/w8xjP
         ZuEftD+mBt+mjG9y0Q7p12eCv0Orsz+YvD1UsXzj7rlHkCeXvYpVRJv3h0Yg3SyKCbAL
         zg51PcH7Pzc8YJhwap3fJCTYUlGUj1bAtzXE7iwFL6/YiWc3uJx7z4uAabQAGe1/3pXp
         sU3g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797677102; x=1798281902; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        b=miDAdxeec7Ku9Fv81VND64u7RxX963f+G3X18qa0/AT8H3nMLU9+9NRlqdu8HVf/Vg
         bKTMuiCqt7vfTDmI38lXaV3X31VSh0P1G1QjPbr6qqD1Lm12+FH3GPIqKpWb8C1bk3pB
         C5Ve6mwLSvBHXSZ6+lDjLtHfz7QJ/VpYSGRrAM4wIcEqdOq1Bl/NgUHym8B0FAC4kUcp
         7SmvpUurNdgHSvY+5LlxB7fUaiYsgJX0C3WnbGr0LZyji0Q82c8udJZcUNYYBpRAVgNB
         +/1z0jrzN/VqUOB3N3kCCfcFOwH5Ow91UnTWSG4g5uSBYTSgBAvMk5S0/XCzsz70IMo0
         JCtw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797677102; x=1798281902;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qX/hNYDuUsEXtArcNxAjycm6H76rHcEdwZktEV4RygU=;
        b=LTKR1Oz+ld9b5HsF9yy/f8Sh9EmwXe+nWQBNL4+ARc8UrHuDdekSva18Jv6UXgV9gr
         z+8EYrC8TsnSHmlZJ7xndlyaV44JK/o6fxD5CEDQowb7o3gTFvX1SylAhCdFSw5dT3WO
         bUOc/1PPQYY4SLY3iq7Bxb5f1MtD+6gw6G8Tok5/1/L5mE5SfuerYnZoDajuINJ96XA7
         V+UlFfmJ48lZ4tgxo6Erufd+Ymq/imZeP66dcJllrayXWuc8pI/qG3TBoRX4PuN0sF4w
         HAkS81uaXaW06nXb17y9xDpaoAk0kwPawpn9gSY+j964Lk0tP9obIbqjhVFucvqqdlY6
         Mk1A==
X-Forwarded-Encrypted: i=1; AL+hErFqRPE4ao8pYNrEXnG9qEHfhwpLqHzTaWFeoU9L/Vv2RypSyHlVrAYnPXu48aVRvfVQF1eTqy0cKNjcZEw=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPlWHggh/i5dvm795VtPc2CE0O+0mFD2ZYHy+OG3Gwhezs+DR2
	pRPizVnmM84qIyvwV1BX+7p8ULehM6PNUos7fmvdVd/j6lFq4+ArZ/2832T5AtNHRqPZQpvNsJ3
	LeJDpodRllUEOGmDGSy3OBJViPpiSe+OmF2eHcz4=
X-Gm-Gg: AZFdTZe0Kkyx1b9WkvnrpqWYC4WQhPDAonPbWcZ2AT6PDzNm/KlcoDjHDQVW7JjhYHe
	VoUDYyz7pyL/ZywZTKySn3EmBU/m8B5sQPxD07uIvKFzxhtaPbTSUMRgmvwAWMVJyU+u+VbLs1C
	WGOuuK4nnKA8k1I1uGrVibBVUk+9dzROHr0jkgnA1LmHZKIerkBmOdeL7Jai+XTy6pIgOtLsmku
	lWAvvwItwrVe2APZ++CtC1+FNibO36ktSZLUL6PxA9ybir4tkAZkspr1EOP+jmqGPRoXyg12ta9
	PjSnvnEmV7VbwGw+bTtJBHea1EPd3myDL9uCBb/PRgTyYT6qgfIJMytRdpetj2A2QROjUTaPbC0
	En5FzPzwPvEsI7Lh0JgPK9JGBILw9Atc2gX91iB5vA5pebOnHpuyTu+N0B9qAEKgSjbhP/ga4qf
	73Ut+6JwCKQS2RajIZ
X-Received: by 2002:a05:6402:c511:10b0:6c2:a9a0:a69d with SMTP id
 4fb4d7f45d1cf-6ce638d4e7emr347019a12.19.1797677101705; Sat, 19 Dec 2026
 02:45:01 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261217-b4-ovl-fixes-v1-0-96b0ddbee4fc@bacik.io> <20261217-b4-ovl-fixes-v1-1-96b0ddbee4fc@bacik.io>
In-Reply-To: <20261217-b4-ovl-fixes-v1-1-96b0ddbee4fc@bacik.io>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 19 Dec 2026 11:44:50 +0100
X-Gm-Features: Aa3M54ophDRhXFE3YhVjesD3nYPGoNoWTHYcYqAS1lOM4i4qFqol6gzu4nLjobo
Message-ID: <CAOQ4uxg3Z-ZRcjpVfP6z8MtpujrNPj6Bq8byfGF-ghug2bEDuA@mail.gmail.com>
Subject: Re: [PATCH 1/5] ovl: keep the file handle constant during copy up
To: Josef Bacik <josef@bacik.io>
Cc: Miklos Szeredi <miklos@szeredi.hu>, Christian Brauner <brauner@kernel.org>, linux-unionfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 17, 2026 at 9:31=E2=80=AFPM Josef Bacik <josef@bacik.io> wrote:
>
> With nfs_export=3Don a file can get a second file handle while it's being
> copied up.  To an NFS client that's another file.
>
> The handle normally comes from the lower file, so that copy up doesn't
> change it.  Only files that were copied up before nfs_export got turned o=
n
> have no index, and for those ovl_check_encode_origin() takes the upper
> file.
>
> Copy up publishes the upper dentry before it sets OVL_INDEX, and
> ovl_check_encode_origin() looks at both without a lock.  In between, it
> takes the file for one without an index.
>
> Fix by looking at OVL_CONST_INO instead of OVL_INDEX.  With nfs_export=3D=
on
> ovl_get_inode() sets that for every lower file that has an index or gets
> one on copy up, and it never changes.
>
> Fixes: b305e8443f3a ("ovl: encode non-indexed upper file handles")
> Signed-off-by: Josef Bacik <josef@bacik.io>

Nice catch!

Applied in my tree.

Thanks,
Amir.

> ---
>  fs/overlayfs/export.c | 7 +++++--
>  1 file changed, 5 insertions(+), 2 deletions(-)
>
> diff --git a/fs/overlayfs/export.c b/fs/overlayfs/export.c
> index bd998a3d8b95c..2a6b3c3fade55 100644
> --- a/fs/overlayfs/export.c
> +++ b/fs/overlayfs/export.c
> @@ -203,10 +203,13 @@ static int ovl_check_encode_origin(struct inode *in=
ode)
>                 return 0;
>
>         /*
> -        * Upper decodable file handle for non-indexed upper.
> +        * Upper decodable file handle for non-indexed upper.  Copy up se=
ts
> +        * OVL_INDEX after it publishes the upper dentry, so test OVL_CON=
ST_INO:
> +        * with NFS export, ovl_get_inode() leaves it clear here only for=
 an
> +        * inode that was found with an upper and no index.
>          */
>         if (ovl_inode_upper(inode) && decodable &&
> -           !ovl_test_flag(OVL_INDEX, inode))
> +           !ovl_test_flag(OVL_CONST_INO, inode))
>                 return 0;
>
>         /*
>
