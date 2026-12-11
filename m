Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994732;
	b=jYlXaT/ABTyarifa4sDKFbLeBp4UzYgQH3psIlDX2b6j7+WuUmqgDmzTZekgz6tYGUoh
	 +kgwzgU73zhldCVjyFJ6IbGTW9QDZ669bug+cCT0pW9d6WE2yapxVQMpwChWudXdj0vxe
	 gSts6r6pYAV0LZzE3AAzJT50f5h4Dq2ysISaMxn0M91Vn+E7prGxQN0+NvVaBF9GOBRLx
	 6KjO8Cjsf+4S1uYTXzSah/R5Ko+Wctr2L7kLgMyoEoVMgtkaEqJ0NVf+joRm83+eaXP2e
	 dsErDwa0IJ4VW11+7RuZ1HhggfvsCcnlPRl2dA9Nn7nMMp/BtDK785kdmbFC/3z1ezw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994732;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=zwcfh2xI71ARF+lMsPUUIW5mM1FzN3wc2kmp+FvMiHk=;
	b=ewM9sw3ElYW/oQW37DTtGalSi/3RD7wAOB+LwzQbhoeHRVWJEXG/cDGbCco9wpwtMMBe
	 Vlsiwroj7JF1yBceam/FXuJiMStNEik/GZCb/vIjhO0M6nldfjWUHX95YfOewT1i0TjH1
	 zqs7L3HZYXcJf2JpnIpP1uuUhI/lEKUDJ8vAwbYl7/5gmujSOyHngyQ7DZg/3I0wgeOPU
	 laMNtK3VcBpbitWntAPGTpXQrFL18tXnJj3NzDRpS6SzRAcJ8mfTYjRCWPDubNrmYNCYE
	 q3Ez2pPzp8IBA6V9LxiaMUZVl9Pr1P47rZDDXzbhARVrC/JK4U1JOoEXeiqF9p0tXWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAbaZH9Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 921A6606A68F
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZAbaZH9Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 316EE1F0092B
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:12:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994732;
	bh=zwcfh2xI71ARF+lMsPUUIW5mM1FzN3wc2kmp+FvMiHk=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=ZAbaZH9YxxZrsEtzbo43iCm15I7oCKzigbezdRu8mTiaZIhypCTc4Ol0iRS79AMfU
	 Kk09RQyGOtQRStoi3LB6zcWnCYXG0vFzc9mHKsi/XxJyJI87XgryxHBZFfcKiLvbM8
	 P3GrP8MQsIaBxzSb8vEuxypZTrtW4fIrVBchKFze58ps7XJTr2Bw/UVBYwJRTU0bdA
	 ZVzOwQ17AncVrQzD63ozn4Yh+qF2EzSKUunfWaViCCW83655sGDLxxX/Rhh9LY+QVp
	 kHIpd/+JFt4MMrXbCz2t+8FYY8nzrGqeNlpE7vn2bcX3h893BMAVbfKdoQv4S43N0e
	 4DtFb0AoPg7Aw==
Received: by mail-lf1-f49.google.com with SMTP id 2adb3069b0e04-5be3ed646a5so1046858e87.1
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:12:12 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFtHjJ/kFqZb+LfiW4Oez7kWcxOsQB2Dpg/9NLeHh4FOJqnBb2Zsm96kgz0IElXzVUn8PMgA2lIyXLZtpo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEHScYWbJNhxLuxr+CNBcKEBZ60L6wAyzZPOmW7A0Im0DWHvd9K
	aF5RiUDJmIIlmzOiSEVfgtIXAK3kloREcCa9yEMnIP6uA8AHPz+jYTYIPmPziR3aSzTiK+H9KrM
	FL+DS0lz37gq8vollFaYT5LEyft/RxV0=
X-Received: by 2002:a05:6512:128e:b0:5c3:99ae:a5b5 with SMTP id
 2adb3069b0e04-5c5054e5f91mr710456e87.17.1796994731017; Fri, 11 Dec 2026
 05:12:11 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211105714.51568-1-bartosz.golaszewski@oss.qualcomm.com>
In-Reply-To: <20261211105714.51568-1-bartosz.golaszewski@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:11:59 +0100
X-Gmail-Original-Message-ID: <CAD++jLnOacWdk516-Fa2bYOmsoXp+OjrL96ddNsftVfb=XN9NQ@mail.gmail.com>
X-Gm-Features: Aa3M54o_f-5I4XDXh62vh_t2eQIjydhwHHpAJNKWnMrhof9bg4-p5PwZgkI1ZiE
Message-ID: <CAD++jLnOacWdk516-Fa2bYOmsoXp+OjrL96ddNsftVfb=XN9NQ@mail.gmail.com>
Subject: Re: [GIT PULL] Qualcomm pin control updates for v7.5-rc1
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:57=E2=80=AFAM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Here's my PR with updates for Qualcomm pin control drivers for the v7.5
> cycle. While it's pretty big, there's nothing scary in here: three new TL=
MM
> drivers for new platforms and lots of smaller updates to existing drivers=
.

Thanks Bartosz duly pulled in, lots of action in the Qualcomm drivers this
cycle, and it's all lining up really nicely.

Yours,
Linus Walleij
