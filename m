Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.167.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796650371;
	b=QaltP+IDA3MMzhCJsaiuo97HXTLtUOOzfmL5fQOz6g8bePhWBqgJWil/fjJu8V0yYsoS
	 Qe4TX9t5V/G5PQAjgiubFQXzI0VkjLQKD6S/xVZ1NV3omrjQn854CxTZEeuG8Al0H7UX+
	 5y7VxuvSeLAgfIL84PP9rQjLq9I2/kz4DxnHe4ySSklBMgyPjYzvDjXuJ6ZPzJpObZsdZ
	 eBSIFp9U3Vm8g0/jY0pILX9+pFgMyoXcc1AyleUs/Dm35FPm/OEGRyUSlOiu1v4qTjvR5
	 yXe6qQFWYhmYeb+OhczWTmf1wgRJkeRLboLFMRbJBEPvnMrgf3Kq6ooO1OZG+gqEmMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650371;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
	b=xQTTAm9DrlexIztNCpjLw1E1WYfUUwXhgBNfiDl5W+7vAfecfb2626L7g3TXxf2mIG07
	 3f2CS9FtHSjEKsrBUJW5ZQU2/bfiyhts9HcqsGjad8s44CgHg6UG90UGgNHL0M0Lg7JlQ
	 VCxkX7J63iiXJNDv90WVFVYYgU5E92aUjH12jgxm6gOAweXp4eRkcPmeN4TQ14r+JTbM+
	 nvxEEHkktsWUDEYo/xWItVS7QnoXQ9uKogAZSeJ3T22NRYuD8/jpG4MpOCM6WygATPLld
	 76jXpg8GbiOY/1qzW0PU4bRL/SGHziDKzM9djWijXJxe5M0W1pi++fpFXz3Uc5vOGUQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv;
	arc=fail smtp.remote-ip=209.85.167.50
Received: from mail-lf1-f50.google.com (mail-lf1-f50.google.com [209.85.167.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC7BA606A31F
	for <linux-kernel@vger.kernel.org>; Mon,  7 Dec 2026 13:32:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC7BA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=odgWbiYv
Received: by mail-lf1-f50.google.com with SMTP id 2adb3069b0e04-5c344258d79so3661629e87.0
        for <linux-kernel@vger.kernel.org>; Mon, 07 Dec 2026 05:32:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796650369; cv=none;
        d=google.com; s=arc-20260327;
        b=pYeo3ekA+3bizOw/XkVulVOdRILs4CI2ppdIoxYSFlrCFrER218s+sVFVbD8SBfirz
         TZgo3EDXbm1GABlgSVdeHXGTdn8AYcFculSaNNylQRr66K9JKIRbnY7rJyuMsizbYtdh
         9qCb3Q79cmtt3Aq8DjDdnPlmOcOcYcSF7CTr9wzG0rShBU08wPBEfpO4/tWkrOCEwxnt
         iwOxRd8KnV5anAROjD8rWUcwhEam5lCAponqkahNXqJ8FkeAHPdqpVvaHF9k1xIyVCvN
         L4NpXGd2935V7jGu58Qrp6DxoawJZpLFAA2wpCoc8FTkXahvu8soSBQ8iFAVcjii1Koz
         DTWg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        fh=eMpeu2vU9TZ6cO2N3FzUUCNa4oNrhwh7byS9JyNxp/M=;
        b=HjXzCI9RDLeGRkmky3iNEdyd37qW52GWfIQOIwMbns4Ya+hFy7V1GmkxkdvDT0aj95
         YuG5NzsTHw/rnGsLfQMqVH0JGqCF0oFHnKidHZTiQOb4G4/zEvu2s6sGkNbvMvUB9gvz
         8KhFG80teLnOfshvIaBFxSTdL+X1oRS1YPPTl3vlxDErWnu28DQ4Mn4BGdksITYKEdsT
         rA1CiC+rqiQnd/x5EFSWllDQXQ+k2vpPgzjgJ3UgfzIswBecb2g+9t0ns6ETQ+8qHuY7
         eBlb7IL7PpJT+37M4qbgSb76wTg+9WQPJhx7p7vNJi3L2yPx8IW1dGx2gC3kkHOHSYUL
         9XTA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650369; x=1797255169; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=odgWbiYvuqCmktszOf8sHxVIGCiyJak8lV8CftizamsdbEzxyX/MLBLl6WlogEBavn
         CMDswx2KtKTd+z4DRVcbE2jaWGtTie2bqChsRi8yoiahFqYYpPCbAh0+L5DhxUGdLgLA
         rY+f5Ioj8Xiu70K9P19ZSrExWJi82Lgp78q6VYkwJzQlPQfriWWyWUSQtq7c6QSQv0zR
         Bu17aAI+AnliHRH9KAbxrNaG5JpNTYvjb6gUuMclwP0QShnynAgOPCnqkntel6xkr0Gg
         9Z/4T6u96eNRNKXBtQzAaK2zyUNhkEeVszV0XFonXg9tMH2avws1C6cEAur5Mq0rS+Mz
         JN6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650369; x=1797255169;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NVfJTJBa1F27lXOuAupevBYLuZzixUEbZKgG5+HfD74=;
        b=rQTBNjnqAa1LkSzG9SUfSKmADvia6vyLyZeOV7q0UVmyW9DPvskwvAkXTaq1qM8lzv
         ubzyyR5wBxGRJ3lnCTSr6FrTzWeKiCWVuLwPiCNdjxA9Z/vsqJncGtiWaffA5r1nfBIL
         Mw+8zmmxJwUOe+uxOLuuxIXIrfXpHiMNmpPLUJGeTRnpLIe2A3zgVpbVaNPfIz6RARE4
         OAxyPeK3ssH9Q6cLg68VWMNkjHg/IZYoYsPopQSiBS+Zp/JrYLeetp+z6KLXzGvGiFU6
         77ffAOKEFyFXB/VAo9mdheStBSRnwna+ovbg/jDg6NBfSxoVZj6MwK5fAI3xndkdPWz9
         C4Eg==
X-Forwarded-Encrypted: i=1; AL+hErGpKKUb442W1X6lgp0oswBVv0LDZ1M6gd27Nh1u3venZgA/tAGRoYIW6mtEmtBrg40866Jv+lmeKjwx5ys=@vger.kernel.org
X-Gm-Message-State: AB4q+uEkBiP3o02bG34NLSiqVexpJjwAI12S4EiI2/Z65TWMHdRDdGzK
	35Zqdh4I7WIVU9aQNvU346LXAmiA4ai0LSoiJg4NN/o0VMzgOSxhwNr6iK6pwpe4nZalsGH4Ng/
	9kiu+o+6PX6DncM7qqOgU+AfgspWByhg=
X-Gm-Gg: AZFdTZcyk8oT88hxbYkGTCtMVl0TCDwkOAPMljXxptUstK7jsiK8oNYDBteZf5CmGsm
	lpPwPQpsn0XDuBqEVs8RABCHhovSTtWJRHv3ApEDlqM5zDWvzyYDv+RqHe4Fh9/MR0odGcrMvPX
	LHMoqkzAIY0m1lA8a1j+3CXHvAnL0AX18pjpgYKpzdgBBx876hNRxu+5ZakOAcyZa5RSac5fUvn
	xkPhZD0FgFFDV6Y0TdAWIJp5iZriQzvxhfqGow72NreIYcwt3JCV0BbVhHSo9bVclsxVAGd/ypF
	ghcWl480A7gDKApN5gDdKFkqbdHN84zbZDmySN22oApkbdoR4zvjP2Dr1Zcf4n+gmeK5bBkVQm+
	xBqghZUnBJ63SS79fGWiKg26Zpt0QkF99VQ==
X-Received: by 2002:a05:6512:2204:b0:5bf:d9c1:58d9 with SMTP id
 2adb3069b0e04-5c3861e4700mr2222912e87.23.1796650368941; Mon, 07 Dec 2026
 05:32:48 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261203192550.1426401-1-jeff.roach0@gmail.com> <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
In-Reply-To: <3bd9d837-8648-4b0a-be11-9e5e36327e7e@oss.qualcomm.com>
From: Jeff Roach <jeff.roach0@gmail.com>
Date: Mon, 7 Dec 2026 07:32:37 -0600
X-Gm-Features: Aa3M54o_PxLWEK34FF_T3X1giE4yTDKTxFNu73AKAK8el2wv9p4cQKeGUCXkQrw
Message-ID: <CAAnD8RZnakE-rraWdPWpT0kffp=MMYFSfQxwFh_+DrVTsBVy8w@mail.gmail.com>
Subject: Re: [PATCH v6 0/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 5:58=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
> > - Keep dr_mode =3D "host" on &usb_2, nothing sets a USB role on the USB=
-A
> >   port (not tested without it)
>
> Could you please test it given the line above you mentioned you have
> a way to do so?

Tested: without dr_mode =3D "host" the USB-A port doesn't work. dwc3 comes =
up
with the role switch in device mode (usb_role for a000000 reads "device"),
and a USB stick plugged into the port is never enumerated. Nothing on that
port sets the role, so I'll keep dr_mode =3D "host" in v7.

Thanks,
Jeff
