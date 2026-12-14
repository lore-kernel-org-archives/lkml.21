Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797266578;
	b=mzxpniIO4paBMYry2jTrZkzVJYRvzDiw/l33HG8vGlxoX4a7SXDUALZ4vTlbxiZtBDUr
	 Bi3dbNaAL34/3UWZ4E81kozGbIdQvzXUpVvxIfj0jAXr+PIKt0BmAQSlcQTjjpbco88tG
	 kOG+fZEH9Z4qog9OvL7g4qatlS5E5VjFqG1OL4K0XXVdP5CcWpSIl+bZe8SNJe3FMNetM
	 u/dAYw4zym++xwvHdgabVn0ZSp8hH+00m3jsFunZTZ6/59dX4+IcewAnBbRC9qnxYv/87
	 ZFgQ8B19a/9kaA9IqWAiVjCHtjH16E0LqtvAg6RScJJ3qZUiXQLyAX1imGitcBjzXug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797266578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
	b=luzVyWWLoDVUi/8kzp2Se1VC763MyJPsAuJTSRe9FZ80qT02/CndzZxQL/K5CONWRhRJ
	 4OMc7VrLC7nrhuvtmFMVYzu/ed38hsqGjzcKIUFjNYj+Q/HpZD/tGKy1ah++sGzU01IXd
	 ++k3JlGIwkH2iVoTSlCVZiRQmnp4u7j30shzEwtwBTxPS+gYN/VLRaPjople1hYxl0+H4
	 UTKmML63zPCGw18SEGfe5tcMrgG0rxgclKkwkhCpl7z6+3vOFF+QfuVBhAPbm19c/X1zV
	 5adDubVIwghM6TUFG5+ZUYI+0kqQvSyXnwS1fyFMmX+0QRSVa4nI/Koc9AVtyRWvv2A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AY5OGNMG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.52
Received: from mail-lf1-f52.google.com (mail-lf1-f52.google.com [209.85.167.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C880606A32E
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:42:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C880606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AY5OGNMG
Received: by mail-lf1-f52.google.com with SMTP id 2adb3069b0e04-5c39cf38c31so2101581e87.3
        for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 08:42:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797266576; cv=none;
        d=google.com; s=arc-20260327;
        b=CJdpSovAUD3aL0DT6mtubzoPdF85R0sCwZkqBkhk4sFSw/ZhMLrrum8OokS9spBA93
         34Xwg0L1tNXsu/fsLUxTiIDtoQwpCYerytCSVsuRv49/Jw8WvN+/Ftf4h3V/2vFws+O3
         RNmltmaMUkg8u83F6j/WvtZW2nI1n4rjeZxjVZOMEgoGsPt7tcP1dHcMJGvs2mWgeO/X
         Bu017yzT4FQ1SFG4OUsz1KQqx5D8FhDdw/UsciSiaL++7oMXfGtK6T3vJS9ka9wNyoqd
         E5+hcSMxZZdy/heyytwCiW/YN78L9e5k4zkWhFbXTOq+c+TNWYrJvFY60IlD4thB50TR
         xJ5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
        fh=2DXCCZOcJPh2En+uaCpkwcIfoy4aNwKvnCYVoQsv+vU=;
        b=fFRsJp6AzXCRiNTcZf3q/xJkoPZ/ZbhYz+LmWzFBkmYhxfQsoe8wsWKjW5ij1WRTvQ
         OrIjcGxEhKZWgf7EPCIab0hrMiuBDAcZGTHOylFB4HB6C7uRGdW3rGjk6Et2Dglpr3rt
         5GspXo5GQ6tuT02pqc+1t4QIA+hOroY99QeJMpGpsjnuT4kKzsnoG5ALi9d8wmkLi5vt
         xhAMUlqSRN/pKKfBoViWUUWL95aYlTZG2NwDyPWCsigcnaY/q6A5VsSE1GHil7IAT/Zn
         PmnolRQfWBjtDIfMiv/0m0MYO9l36zkXbb+kV1gd4jafxqsfV3B1kT+JfCilZmhjRaTX
         vETg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797266576; x=1797871376; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
        b=AY5OGNMGKzAfDw0WwZA9VR6Zs/RlS4AEE/pzNo9inaGHOzhXSvNfJnZzwg8Eh/kRGD
         0BMg0Gyekqk7ORGq3zCqa9Q1eqZvm6YwLPOHaQbUp4KX6rJvcrJ7SQeucd/Yj7L/SQiY
         9Ozgd7n7ei6X+ypfAayKrIGtqCON1aMPf6/OkQ8Q1eePRq9xBqlkXTJlZmCDIkpT+aNo
         KFcbrfB1siUwHkB5BvZaiQQHYgoGIJtCU0lNjrhlbX/8ENpT6qG1wG3WUnze7OIeozDJ
         N3Vy38qAHpFsCANlSa3vZemcI/SDi3wbS1Ogp+azcZQQbpjh2UPpV7W5nhf3hPbT4D2/
         +waQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797266576; x=1797871376;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nx3MX0Fe3S6LsGRjxBwfNqEg27gYYq9FE0qKoa5D4zQ=;
        b=MeiGbDi4afdw2N/c7iAeXYq3Ov/nt2G96IXX1JQR5EEZTTdbs7v5HCVF2ONdwPNzqz
         dScCog4Uf2+sFpBGfciabulAtRN7Cv2A1V0ru6IsLQ3g+NeUhc4aETOHQVjXdfn56eIW
         8KX2vDTq8TPgHRyiZDxXv69oWyM4BgME+YhxT6pkXkGAe71EslV7ozHRNmSFbtuNJtKy
         RF+2n685TG5G6QcEk+XKMgMrZGaI94o2470ZzjvQEap5G0Qr9DDpOcC9Ng97aGDsAXvN
         qXzAiOgnkrT3CpMab7Ki0BellD7Bg3EafdubfMdfAvT2iQDDeSgP+shefAskD0ugX/wH
         fLRQ==
X-Forwarded-Encrypted: i=1; AL+hErF+3MdAlOUpVmNLpSkk7sb7LtjdmkQGx59O9gtZPeAXKloROuDyDGK+jauFg9uediUmbiIMbBpNX7LRqDA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJ08SaYRX7Lud0dn2ZBZRHbSkHKztBHSlvuVy5cAZnEAmWTlMR
	u8h8xDsT4yli1A7glS/gYbu1xnqFAK2PbO/oukY8MlKNhimJueaeSpUPVnQnna2CapFLJHGEqm3
	NhPNpVFlWxV1zcTlWfE1pkQEiIGn+zHs=
X-Gm-Gg: AZFdTZd8HmR+ICulFzB+G0ryhWXzT1IL6o+LyLJHVm7QcjYXmtffL93nsH0LNcHQS45
	ZsnLumncEvhoBzwLpp+irKnTXGPw7RbT6R0/Cixv1NShth9gAmrxIbMHHUjKGyE90xlKd5rbsTG
	aW0Db+VmZJkdcYL3FnGH1XYqinMdB4YzkMIJfKCi0kJcBxppX5svFqIiq5ljuAJv1nEuMg8iOJf
	9r2wkhq91e8BujThQPx5kRpXazVa9na3aLTQf9qM++5vlMdQUqzwsKE7RUbjYAuxoduPGNspZwi
	2ag6R/6Apw//hHOXji+lzcRHWqaurTenpjDimT2nzybGRfRGQ+rPP3BYejGb+1xbMmKvF6Q/o90
	zeKKEq0zFwxjpT33W6VhiB5cJ7iauVrklYuLHZWUy4FQborTHBE36W6d6sznpl+YeeqOENF1L8r
	PimX6TcQNVH7A4dEZnldZH9z+lQJJOHtq/r6zLqqR14q3sYQRZdBtt5IF5zymL4n+RVmKG5F55t
	e7oyeuQ+RnA
X-Received: by 2002:a05:6512:33cc:b0:5c1:4e90:27d0 with SMTP id
 2adb3069b0e04-5c5161129b8mr1983278e87.66.1797266575474; Mon, 14 Dec 2026
 08:42:55 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261214-amdgpu-devcoredump-fixes-v3-0-27bdb51dc5af@gmail.com>
 <20261214-amdgpu-devcoredump-fixes-v3-2-27bdb51dc5af@gmail.com> <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
In-Reply-To: <SN7PR12MB8769562AE73A95BB07D48E88F7502@SN7PR12MB8769.namprd12.prod.outlook.com>
From: Matt Turner <mattst88@gmail.com>
Date: Mon, 14 Dec 2026 11:42:40 -0500
X-Gm-Features: Aa3M54rxHVhUZwjpKaPNSx6HQ2NioJ4leXp5TCEp9diMQaJrfsCWZSFtwjDjZAQ
Message-ID: <CAEdQ38FexfsNSivZP6PnCVTihnXTdh_T+ORCmECQ6ezYDDipSg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] drm/amdgpu: don't unmap legacy queues through MES
 during reset
To: "Deucher, Alexander" <Alexander.Deucher@amd.com>
Cc: "Koenig, Christian" <Christian.Koenig@amd.com>, David Airlie <airlied@gmail.com>, 
	Simona Vetter <simona@ffwll.ch>, 
	"Pelloux-Prayer, Pierre-Eric" <Pierre-eric.Pelloux-prayer@amd.com>, "Ma, Le" <Le.Ma@amd.com>, 
	"Lazar, Lijo" <Lijo.Lazar@amd.com>, "Xiao, Jack" <Jack.Xiao@amd.com>, 
	"Zhang, Hawking" <Hawking.Zhang@amd.com>, 
	"amd-gfx@lists.freedesktop.org" <amd-gfx@lists.freedesktop.org>, 
	"dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, 
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>, Jatin Kataria <jkataria@netflix.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 11:05=E2=80=AFAM Deucher, Alexander
<Alexander.Deucher@amd.com> wrote:
> You can drop the enable_mes and check and else clause.  Gfx11 only suppor=
ts MES.  There is no legacy HWS/KIQ support.  Other than that, the patch lo=
oks good to me.

Thanks! I'll send a v4 with this fixed and a couple other fixes for
things the latest Sashiko review noted.
