Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994640;
	b=G38iigiqW8ggQWgSrz3KgAG7k6bNJFaFjpmgZxG/4v4HztuJlKfwAH6xfa5T1Pai2BWP
	 zftLpCZC8hR5ZmkcApJDxsTOJL4iUCmoJhcDMo12C1xt/ti+uzHHr2nBTVGmMQkenNRmW
	 s5vAIadBzzrNHQF+s+qDKdyw96JoJU+4DxQiDvKPmECzSuxXk/4uoA7xybsF+Qzi3ZrAu
	 HCxCmzHgNtS5tBfTH05VDF0KcvGaiL0iIO986/pQDiO1YXNjXQw+q7QJtbdrL8fLkwaFv
	 O3OJ+zgKya3E87nGUohVEolvJ8QtSd4RLdM6msmlZOwIx7s7qZ7EyX+xlNoetj6eF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994640;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=25J6j5xCPTmGWU3G6y/X/t6Evc7jaFRA2NsTwLrMcQg=;
	b=vbK06buPZ+7srYKIzgqUu1javff7krSzO+kLMDm5WNo4gEzlFu35Hjn3V3RmFNI91Dwt
	 XQs1ROFNmHkw3t9sOabxGceqTlQIZvmc51FKxR7LzSbEITWxISLtwj19LBdHNtszNMGYC
	 V5IW458Qb+41C7w0Mzt7BqwzhvmTqXzpBGQK94IaPV47rBO66yYn1HI1utR8JzQUnUEga
	 ogDrIQ1g51RusERsnXDWAhPRM/pFbP6dY0aKeAG/D52XhJ11uzllNnZ4V1jHXVfd6Y6ME
	 bSeYTVrHVUf+tBIZmcHkHlfL+OzxwZTgpQMyzy3fnWqp+smTGWUzQBlRXuu41hSTfLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9HgDsmt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 966E8606A325
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:10:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=d9HgDsmt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31B3A1F00A06
	for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 13:10:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796994640;
	bh=25J6j5xCPTmGWU3G6y/X/t6Evc7jaFRA2NsTwLrMcQg=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=d9HgDsmtHcGOOA88OUSxuZIrzCs2qqhdC7fHV4wRHIzROTE6+Nxpe3scaEk0dIPmS
	 dFeCX2/f+VRhJZVVGM6cE68Nfosmh7rtaFfupAUB1vH9xZXEorJfoN4T4oDv+P7Uah
	 a6mdZlKwjttckkOeuol4QaWZ/mSvQ6ilmZzPyKQq3AZ5tUvBJcUNmeUk6hjg/YLjEw
	 Rk4/cn8V9blrpddTmc7rYdorDlEBSJwStd+b8RMsgAsfqCChThaoxgticjPlFqq1tA
	 KSpCSH8O4jhdQTFCwYYYFHkNjGIkBJbLwk4p/ujTFgOZrtm2qotYM3W9Aij5SmF3i9
	 2NjXkc300bE1A==
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b03fc6c85aso5300811fa.3
        for <linux-kernel@vger.kernel.org>; Fri, 11 Dec 2026 05:10:40 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErE9ne4V6fCb4YH3bGMyK69IFpeawt8tHXnwSpHZCWT8NiqLpisw38b/qtFONenUmlkWyuAoDUM7VDcd2N0=@vger.kernel.org
X-Gm-Message-State: AB4q+uEPT3cz673pF41KS2Nf0s8QqQmwydc4xMpRSZ2goyZRl5nrMmo6
	YUnwinqILegptc1nMJjw2wGEKgj2rAfbiNK5Ox5cRPpqr0EZvLrETE6Ag41zKY4k41ylNRPP1j+
	Ll2Rw+qcB6uJABGr2ik+CAaOlLkB1KJE=
X-Received: by 2002:ac2:4bc4:0:b0:5c1:c036:642a with SMTP id
 2adb3069b0e04-5c505553683mr714918e87.33.1796994638968; Fri, 11 Dec 2026
 05:10:38 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
In-Reply-To: <20261211104002.40420-1-bartosz.golaszewski@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Fri, 11 Dec 2026 14:10:24 +0100
X-Gmail-Original-Message-ID: <CAD++jL=8jxfNgs4TXWJsW9Sm8LDEJUA3Oi_iQRAfGQzOagePJA@mail.gmail.com>
X-Gm-Features: Aa3M54oEnrVuxGUETXERMdtH5lY6z4QRDL2HMc8DEk9TV5HkuMhUGaaMgWLdu68
Message-ID: <CAD++jL=8jxfNgs4TXWJsW9Sm8LDEJUA3Oi_iQRAfGQzOagePJA@mail.gmail.com>
Subject: Re: [GIT PULL] Qualcomm pin control fixes for v7.4-rc7
To: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, brgl@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 11:40=E2=80=AFAM Bartosz Golaszewski
<bartosz.golaszewski@oss.qualcomm.com> wrote:

> Please pull the following small set of fixes for Qualcomm pin control
> drivers for the next RC.
>
> Thanks,
> Bartosz
>
> The following changes since commit 83ce5ad7e1115b39f71fdd961da6b1b05bf259=
2b:
>
>   dt-bindings: pinctrl: qcom,sa8775p-tlmm: fix an off-by-one bug in GPIO =
count (2026-12-02 09:34:00 +0100)
>
> are available in the Git repository at:
>
>   git://git.kernel.org/pub/scm/linux/kernel/git/brgl/linux.git pinctrl-qc=
om-fixes-for-v7.4-rc7
>
> for you to fetch changes up to c871c47ef4a324764275fe36e05b5cc92e73588d:
>
>   pinctrl: qcom: lpass-lpi: Don't touch reserved pins (2026-12-09 15:50:3=
8 +0100)

Pulled in for fixes!

Yours,
Linus Walleij
