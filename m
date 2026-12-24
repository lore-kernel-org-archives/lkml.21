Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798139682;
	b=lT4s+fdjRvSZzgpJ4twcfvQQTERIqqOexK2NlLhap4OZhs4faJ2faEyrWf9YxZ1Q3o+W
	 f4i1mYguWdrfrBH/yNCYfVjEM/hNtagPnnlsax321nuNnb3j2vvyUMwFpB2I1q5OIwk5t
	 xoC5XYN8/0PqS6E5JijavubxFr9smtZdtAAMpIS3I5FT9fh82QRg6aJPhep3RhUnvg/HE
	 BmGE4Hq68YCBemU9id0U1wMGKs1rPk2AzHZShhIsb9nDafHzk8i66YjfHSuBP4lsD2VIC
	 9qin8uGD9MpZWsvap+4LCBXvJHM4dm/V3jk4p7c1JwH1JI68evdXQgmDDoZ0pSuu/wg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798139682;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=/ygDJFExYhctReNpYlWCkoK5sq47ip+7NxO4MdqZ/1Y=;
	b=lAFt7sM5yCDXEvb66H9Hwpi6Wt+8acnGBqNsm6igdDd/3N7fwCa2b4no7tXw1YYz8s+s
	 TwgjIqIyMsM/ooKEPcgs6XVYwxHBpT6Won0312FUunZGxaVtzTYe5c8Jf0NZb5yo7hhZ4
	 Eb7HHj/Cw3eccyZab9bVHG4lrUGBxLVRX+4pUUfkU3xpfmvf+hbs2FuNOzEVlPjW9wwPD
	 CZvnFFU80fnjlJyxer5fNdsKNnKoHMhtRH7f4Qsiy26cU4atFQZOip0oeT6MnAZCFRPdR
	 6kDifPfQvd2vdAT2EFw10yp4IlQF/ko4UfG0YhlXkS1vvYNXQn8H7M18StVPp4iptSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xps9hWvZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.44
Received: from mail-yx1-f44.google.com (mail-yx1-f44.google.com [74.125.224.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD54606A31A
	for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 19:14:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD54606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xps9hWvZ
Received: by mail-yx1-f44.google.com with SMTP id 956f58d0204a3-681efff3512so2466865d50.1
        for <linux-kernel@vger.kernel.org>; Thu, 24 Dec 2026 11:14:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798139681; cv=none;
        d=google.com; s=arc-20260327;
        b=PJL2+fqtT+j3HfFOW3Xo0TqkEa2sxhegb13w5TIZAJnuWPN+q0Sn92wexAQJ57xFPo
         LQiTNEJ4nC0hshgNr/crZsoxeZanY70zovmRs+o0vdZJbqs2a7G6rlDCBhj3UNRJR/hc
         pIDBJOqEyzO/xiv6Wer21lPnUSy10uBRi+hz1skjFHIQSJsIJNR0H6kQQCfHMsM4t+4s
         3pTN5H5ljqdMtNTDXRObeauo9bET6txLjcCQE/DxkaU7ZqAiVhdKhDFJL3X97t6Drl0q
         nfpMINokbR4+huGXQYY2qSjR6W1kz7Ow1iVBgS672+B9iMKDFqP6VTyQhUEUY6gY3R8L
         Dzlw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=/ygDJFExYhctReNpYlWCkoK5sq47ip+7NxO4MdqZ/1Y=;
        fh=ZLWcxGQJWyEZajhsfVSEPcjyg6ADnAvzMySp89KtGuo=;
        b=eT+Wb7eh0C/NGjaOv7peq6+2ccYrbYWcfUW8fG11B5JPmKykA/CK3/GGqM+8ks3k4R
         D4v9EMYSeYkN8QfJtB1vop282joJ/YDHleh68vxfE361vvzn5bfwLzNhhGThD0feBn00
         jZp/OZVqDzXhS9wlzzm7u3CdVfRG1cNHQ9Xrh8qdWLU60IJDdGlMMCWuR6GrQ8SLMul5
         dTmo05mwCsIzNHiiPHw9ywulzqLj/0fk/pc06AoXJnWdGz/13ZY5H9WYqZvHqCjmxo5V
         kGtBO7q/caYHp++HSOtKO1ZNTaLF63xBViDkLs1/miqs/9LRFmuksDBesgVYd+d916uF
         ecpQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798139681; x=1798744481; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/ygDJFExYhctReNpYlWCkoK5sq47ip+7NxO4MdqZ/1Y=;
        b=xps9hWvZ2ITUHCXLiGXKeiZhqvvmEsy69S9FPDYso+kXbhmBqu02Brt4LUvxE2/4I7
         KiU1vWpBPN0za28FtecBSlidhk5vNvNI1/y2cCKoujFNazrKQ9NUL0rCc5uAvSSroQdy
         fQpkdGJccACUK5Vec/1LWr7U+hwYOMogCt36SG9EXLb3lzgX6dmFOR/H4we+H2jShW2M
         z6ixKrf7OBfS2g4gdFoe94ZJJfeWQzNJZtAsTTixFkRDC3Dafwc2nbbmEcnBhZWgltUE
         qfR6PzCo7gn3hHh5CWW713y7E+7xGwDX4MaZEeqJ1OEc/b7VAtnYSdm3VGj6gggQXVdb
         K+7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798139681; x=1798744481;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/ygDJFExYhctReNpYlWCkoK5sq47ip+7NxO4MdqZ/1Y=;
        b=ZjGcoqQ/MGpej/cuC4kTXCK/NO9sihY5sWjKQ6o9qs0BqZRbTTNoeFFutxcgb4l131
         O4iZ2aRG5klsuXuhLKQvMfNTLK6caJm7sZpMjwXQaC5hjqstAWF+U9vdYtJZY2tcgApp
         z4EtVYPfzP+hU+cQXKf0ceoI5c6hDNOlexhCa4PvUsZsvI2CQ6jXwANPJv5imUdW8dzO
         LtMl7uZoA8bd0Q6moQ1BDrGkYp4l0J7lf0YsC6ET4C9p3q43RL3t4rj37rXMOpM0qvUh
         Zypq8pMGtdGIpelNDAZvd11pA+XcvKZNlm+R8Iv8nheWWNGzkKJGmEJF91g+owPm84RS
         b0bA==
X-Forwarded-Encrypted: i=1; AL+hErEAfe4jiZ9KEEirNGpwyH3yxCJbIGDm85cD1bAAePwrDzcTDzQ5+wJJNTQ1ACFM+N8crf20H8U/5rhGuJE=@vger.kernel.org
X-Gm-Message-State: AB4q+uEaSN+XLOBGUKO8/YQNnO1qXWD1jcgbs5sz5Wwz0eM6l2HmcalJ
	vhYVEhsfx7n9EYEuALq/QXnc7gxFbOPOu1p2RHsOsGyUIIXa72X/ylMr1+bzClI17YxOvZoxwFz
	Qu8xTutxLe0Mry20ilC6TJztahd/F6ODUqyeH
X-Gm-Gg: AZFdTZfx0dmka2xcGXq0tACsavpr6vmV0JFPFcCghKhKIkJ5pZVyykyByUMTwOQXH/2
	raht/LNWen/btdImIiESE039cIxyT2d8aFi1wI1aS+S/QKl8puLKD6zVoPqXAj9sWrslXDV/RFC
	7A9iw5N7dkqEN+cIxLgbTUW2dlr//4SQiOeqaDDMYS7ktUy8ju9jbCuVti6zOMtHQZSDVFdlCbG
	84lIa/hteG6T2+D6X3VEf21MX8VmWS2GDkMLxruLiOKZOs1FtvODOWUvAOrPNfpsKkBF6grMLFw
	Zan5D85IHHh7yIbvtoVa7LoMesyJP2PADPqK7hSkYF2ohJ1RbOrNa9zHnuO35wqQMve05HipeSR
	qFoa7vlIv+ODeidl9+9fJQFB6Ra9i+6YPM3pjOnhOK26EZKax3X6k80X+HfaX/oI2eqiNMknm/J
	+vMJiwFi+ZjSdi6hjDkUdSPA/yqpT4W/WEoyoE
X-Received: by 2002:a05:690e:4814:b0:67b:fdfb:1827 with SMTP id
 956f58d0204a3-6820eb86090mr2429582d50.60.1798139681386; Thu, 24 Dec 2026
 11:14:41 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20260811121831.577848-1-yuntao.wang@linux.dev> <20260827013134.1486880-1-yuntao.wang@linux.dev>
In-Reply-To: <20260827013134.1486880-1-yuntao.wang@linux.dev>
From: jim.cromie@gmail.com
Date: Thu, 24 Dec 2026 12:14:15 -0700
X-Gm-Features: Aa3M54odp03GorDobTCyliqt8vplRGtr8bnhagl6wf46gcwQ-7OuJL083a-25vg
Message-ID: <CAJfuBxzbTPM2f5kDLw-MNs+5aJTGA285vyTjxqKU8tduANYEFg@mail.gmail.com>
Subject: Re: [PATCH 0/2] dyndbg: fix incorrect mod_ct value in dynamic_debug_init()
To: Yuntao Wang <yuntao.wang@linux.dev>
Cc: akpm@linux-foundation.org, jbaron@akamai.com, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Aug 26, 2026 at 7:32=E2=80=AFPM Yuntao Wang <yuntao.wang@linux.dev>=
 wrote:
>
> Hi all,
>
> Just a gentle ping on this patch series. Any chance someone could
> take a look and review it?
>
> I'd really appreciate it.
>
> Thanks,
> Yuntao

for the commits, as they appear in akpm/mm-nonmm-unstable,

Reviewed-by: Jim Cromie <jim.cromie@gmail.com>
