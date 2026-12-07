Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796685127;
	b=KE/JKWnA/BPV5TGPgik5omnrsxe6ZEzSmBix+sMPToszdx+FnzYE+Ppaus6TsYGbeJt5
	 m+4uquA7dS9oCB4XlJIDnya0jVL/ZM8jE5qSVY5ta+grGsdbuJz5cL8ItjcFhEoT19wta
	 AicQl9K47XUm/iXFOJWlGPiKnvYkAtqvJL7NcBIU6dCpGPaOwGRIokKneIOSnvvwm866g
	 aP4kIYWaFrgnWEYVfWtonShc+OrRRHeAqWDXuaaEffQzzQ1Npbfaz1x4i7fHR8KE1KGt8
	 1P7vVZNMTBAwoJGqMhCP0dkYFSt6fLzW2nGzVh+wAw0IdZWfXWvKCEtfYkzO+BXsnDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796685127;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
	b=n4aQ/VK6/QeipwNRrpa7bUvljX1C0TPV4x6Oy7XDFfuNLoqZfc1aCX4U+yQLyQB6uld8
	 UJv2NNQBGMBF64MTFBqSrOYwN5h4PO06tv2GbsvkTuSRwsE0XEO2Nw+MT4HIwPO3GG5cX
	 hsP1F6CmorCDo8AJFFe33HVmcCDw00OTmiPEMEXWIikfGO6tQYdQmK1bQ4SX/UxtIbSy4
	 BlHFqIuVQ7XNzQLUdNwdBozWFLprQE40a89krzu2w6O09Eaw2ugo0YEeOEhjpideyQ3Ee
	 EC5s/glTVN5lI99kmCl+n6vjbBgyW7azbxNkw0nB4kYi1t8N+VzhWQZFgIv3B041ifA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfpPkWp1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.180
Received: from mail-lj1-f180.google.com (mail-lj1-f180.google.com [209.85.208.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71536606A31D
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 23:12:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71536606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfpPkWp1
Received: by mail-lj1-f180.google.com with SMTP id 38308e7fff4ca-3b035644debso3055611fa.3
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 15:12:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796685126; cv=none;
        d=google.com; s=arc-20260327;
        b=L4GhrYSKGGq2TaZ/Khfi0WOVqkBhoQJeZxfS8rH3KuAvp5TpFdYBwfsxaeQ+bmaVCk
         FnpguHJLe64FhS4X9iTCr1wwwIOUjlQZMLOPC5+LGcaqHhYYgOSE1exsnoW5URdOGyaL
         /o2aFilM9IDqljzXtBwlBJMRbrFuzOdXwkUXruYcvcNh5oXGrPmiyvcm7sp+ApYsla1N
         zWvC54e7QiIkTHpqVPwWlUyWDvOxj//sNmQswio5ifJEBdyCeV8C9OPavSparsXQgSWx
         rCzXKpaRNLCiTiQi0VUNXNhvP3rB8CSq95/yx6juVoHAcAsLqQyXrdT9qZoxgZ0+4ErT
         sq9Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        fh=vCFbRfK9eHPkYbWYqRfK50l3LpDqISOZGSzZRpH+9lE=;
        b=GV+KcCJOTXpyUjVNQ+h84AvtW0SxQnxbJAIU0cwPRWSdCYawQaVyazkg/b9M6VbPJV
         NVYuuq0U2kklElHmx2/Ku8VoMkU5Cr70dR5aQdJcJSlrVn81v1ZezlUWGGSvDDTCwuay
         jlzfze0krEiGTB9Y9V3xoZLazS4oexWiDsBoIjFfD/akvzPPng4ahh6fzsv0wz532zoo
         wmL8K1X1Od8Evr4ef3k96PNrUyAK1rHp9X7NP8QgRk08pn+rKFNcqGrTxxjVJspUGmQp
         uv3VbGiBaPwe0s5Tzv2RbhDX/s/Vwo2Q6IcKObXTM+VVYYbyRb+kNTh4Sxc4GIkGR/J0
         3M1A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796685126; x=1797289926; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        b=DfpPkWp1khkkEZjq6rJ9KttspDUai7iUL7LFGFzxuKjyzT3PI3n4KbbDOUA/gpZflQ
         Jydc0FBT1Kjb9DwRxCyENEwDZafC7VDUZMnl0E/w9PsM0+KqizsTXmPATJJMrCs+TL3S
         /SgW8ANbKxE4frhA2z69b5v8cvbeTlsDnSfkm5BwI/G3oObTpyJzpJhW7VfNJ9xQtLBa
         4VCb13d5A1ZpwbbR6N3+JyMDuWltTeRIyK58JqlOyTe0kPb6mMmL4dAM5ohwK4hV7pOJ
         LuXmvL1+3YZAagV9JYXGbVJLgI5yVlPRoUo6+a35Z1NHDa6oWTtNe3h8paPM3bceJ9mN
         Vfaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796685126; x=1797289926;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uDJcpjwgtAfKHZMGhshCH61FsvVtQ0a5HMkmn0pcE1k=;
        b=oSuRFN3uuNEJ12VZFQ4RDXBtvYvpRwiNfSyCzcb9zGHnvL3bZ0PnhwLk1UN8AxJbca
         7WKm/JR5LBlw/sQ2FkrEmJstvhxKVEi5fcQd/LkYHJhBLj+3iDByGtACXjOqJnJH+8q7
         DZWhPoxhDWBL3i+DYuCFH/oqFiOT2pjsGXHhgg1VTWzBfq9Gz++eEJYIXBGLKy7L+Csb
         pVR7j4YyIRfMD3OViDSFdPTTHh4MXgET7vi+Bmc4gSZqvqESl3qQZszDUCbbgthiLIje
         mZGTdZ3W9JkA3ffgp7K1RH8OVXhTs++ltVQyvmHkMNLhsC5ijpm4eVj27AIOifMpozZl
         2woQ==
X-Forwarded-Encrypted: i=1; AL+hErHEmth2d0vrqSJO429QE+D4AogH8CRgUHHUGjPiZpSYKrtNn8IsPAEU+wqo6DMWTnvJL1XK/Ik8SwwrXV4=@vger.kernel.org
X-Gm-Message-State: AB4q+uG2BpLGzpa8RuhObpBOaWte4jfxAcEEvoCtMsv8GiDSkN7vop8u
	15Bln9pujoynWDStuRgtboNBC+IPPxV4FbIc+ByCdl9tQdaH+3MCTraqaCA+t0+nNVYLHGd2MU6
	hqQKIuh6EGyNq4GoAuCx1MMfY0+K76XY=
X-Gm-Gg: AZFdTZdWQAOsi4C4jttTBpjWwcmIKUn70iz8x2wx4w4dtjK6iRXWWn9AH8DYDlF4DVR
	WrJUDagHv9aQrShhEC1hksg0hua1QvNFEG4asDOyR2w+Thk/Rb4JR4l12qAHijM1UVl0pza1NUL
	atQ1ocMIu1wY3OblSewGwvpJ3KmbxvsDKtsm4G8BMxXvX7QxQSRP2ZIr7qSIN6mlkTq2g6joLrO
	4PtZ5j3D5gfWWLKk4XDuTkttCqRMkVhjzRDK13APU7ZVY75O/Zzww9sk0yqeYmqZSBCBGLbcZ7R
	Vu8KwUABv83bcpUeaKfe0VpVHdDrOFG5MAXjd+PE5g+rOH2mYp1iN7zyMkFupHxebXHGFDu6ZzM
	1SGlXbk8AZsvw8Y1Dl8xB+JzExzS05CYqCW6uzU3XVx9OSVkuhLerU3dIeW+3LP1BvKxtrVg7u4
	QOxdbOzXb6nXuCZAq77KbisZIl4FhIEgDuET1+fx4FQchSGcprxDojFcqY0uev3w==
X-Received: by 2002:a05:6512:2381:b0:5c1:a403:628 with SMTP id
 2adb3069b0e04-5c3861c5ce6mr2804743e87.51.1796685125379; Mon, 07 Dec 2026
 15:12:05 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204115429.177264-1-vishnuocv@gmail.com> <179640976862.24655.8018587857197070381.b4-ty@b4>
In-Reply-To: <179640976862.24655.8018587857197070381.b4-ty@b4>
From: Vishnu Sankar <vishnuocv@gmail.com>
Date: Tue, 8 Dec 2026 08:11:25 +0900
X-Gm-Features: Aa3M54psN-KFlf9RzkLtShBIOUNOxIOmQTs4-aeAivrOlLPjXhSrwWCJWvIaQn0
Message-ID: <CABxCQKvh7HHv5VgXNrXm5J8=1sZqGGdERVb2L38Y+Ha2U=99cA@mail.gmail.com>
Subject: Re: [PATCH v3 1/2] platform/x86: thinkpad_acpi: Add helper to read
 fan RPM registers
To: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>
Cc: Hans de Goede <hansg@kernel.org>, Mark Pearson <mpearson-lenovo@squebb.ca>, 
	"Derek J . Clark" <derekjohn.clark@gmail.com>, Rong Zhang <i@rong.moe>, 
	Henrique de Moraes Holschuh <hmh@hmh.eng.br>, Huang Wei <huangwei@kylinos.cn>, 
	platform-driver-x86@vger.kernel.org, ibm-acpi-devel@lists.sourceforge.net, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ilpo,

Thank you for accepting the patch!

On Sat, Dec 5, 2026 at 3:42=E2=80=AFAM Ilpo J=C3=A4rvinen
<ilpo.jarvinen@linux.intel.com> wrote:
>
> On Fri, 04 Dec 2026 20:54:28 +0900, Vishnu Sankar wrote:
>
> > fan_get_speed() and fan2_get_speed() both open-code reading the 16-bit
> > fan RPM value from an EC register pair. Move this into a fan_read_rpm()
> > helper that takes the register offset, so the following change can add
> > another register pair and a different read method in one place.
> >
> > No functional change intended.
> >
> > [...]
>
> Thank you for your contribution, it has been applied to my local
> review-ilpo-next branch. Note it will show up in the public
> platform-drivers-x86/review-ilpo-next branch only once I've pushed my
> local branch there, which might take a while.
>
> FYI [if applicable to your patch], as per Linus' policy change, also
> fixes are mostly routed through for-next unless the fix is for a
> commit introduced in the most recent cycle or is clearly a regression
> fix.
>
> The list of commits applied:
> [1/2] platform/x86: thinkpad_acpi: Add helper to read fan RPM registers
>       commit: 9d5a71c29d7bcd302d9b39aa8fb9e157df15935c
> [2/2] platform/x86: thinkpad_acpi: Fix fan speed reporting on X9 Gen 1
>       commit: 94f56401ac6e9316708574c40d5b87ee125459b7
>
> --
>  i.
>


--=20

Regards,

      Vishnu Sankar
