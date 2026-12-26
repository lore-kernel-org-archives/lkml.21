Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798269845;
	b=m6YumdazEwzljAah9o6bZDt9jBW2tJU8yiB/JK3QOQe5zvYVfOs3bRkTXYWbGuVTgBAa
	 iHA6ZAE1dLRFTpl9JAd3vAwDfTotc3JmXnVHEZ35/xv4ptuIXjvyEU1HuGL9w3K1fXMN1
	 AnxKLYr+52vDtX9ypKXtdmmoAgZ+efEN+74K7LppPUXCtgfnJdsexhENadusf+KLy+I5u
	 6NB0wudFBBj/jCyobT0bC16PCQQU2xVbiBrNte+W7DEgiG/7fyYNpa2Q9NoFgFO+Qxwj/
	 UaOuZp6WunR+LrcoKH5Rjqfa8u+8uDQqjoYWmYS4REE7f2Wddmr522bm+Q1A7ELE7KA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798269845;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
	b=1iRoes6BR9Kce4bNlqRD2JClqwuTvMQu74m/ktc0pOHLsIP/NbX93450sjSBn5pXfLxn
	 3t8+YnxIo2anRdwZPqj0aJpunHi4ieZ9FyJnvUPtWKFuA83Bi0L3+ypP0Ps9qKhWAh9ZF
	 VkAYBXieOGAAP90TXrWgr4Isyv5OKlAspVbyWvJyzbRUTY8W63GoT/VBmW5QXsFSqxmO2
	 /e66ZREZuv6gzY26AqlJ/+/KodsWPEWD+nrirYHxZ3+4hE3t2i0swL0ArAffhIUc7xa6i
	 zzsd/CCgjzSsup2b1uz/1A/RThqcAwR+YXn5/DShHpGjTXtBg775Jj0z5SATyuiwxoA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2125D606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 07:24:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2125D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JKDyIFed
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-55f5dd35dd8so36387821cf.2
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 23:24:04 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798269844; cv=none;
        d=google.com; s=arc-20260327;
        b=OdPjdIpTVSJkbspr9rTo8dh9U0gFXDhxUfEc7bNxZHb2KpmUOT2WLAstATfjrti2IY
         fh8ybDVdqSKSwtn7Sl8BczMmRJ1Lb0+Ppw5/LjHwGqN1hzzsWvIn2gsV8Of8HM2Reapj
         lloMumSLEKfQqRrcBBXglvzxiq3x0jabJ7VJ/GM5H2DMlaT5IDivtVxArsxPABwFzQ6F
         52nDSXrwD0usNriiSMF1bbJ2EuifO32lvuz029aUPyYZrlBJ1glGO/WpwxNDM3UpdtPk
         4KWcd1YQ/a1LYkq8Xq42a/Z1dzYi72Xuoa1hrCG/uqxzs/j9oDgqJIWSApjFPVxbJ+9a
         1MeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        fh=ykyE6iKulkZRMxoXKtzioeRAY6jLAvCZOiNlq3jEC48=;
        b=Q73a4Os565KsnBwxb/KHeQsavjSSaCPWJsmeB9LEZSm4/ym86IVxueszZIepSBPvNC
         rhb+5rObU0nywdnESX4L0pc/gKeJqVXCRDkff9QBTdgf9IvT/8edh2FzdLTt/j/+Sxh1
         IHreaYlD84KnNVv4a/nTvccOQDT51RCj9bs1cJKWJkmSPMA6Q3RsasTAq+GWdBJLjd2W
         OBY2Lfq4phQlBcX8TIiQDe5F78ZUlz3LVOQIUKROm5PcpSxapvJHQ4nOE9PRYIKeRHct
         CmxaW8HIIPDR/NZD7YY57FD3Aj/stMn1Du8Ct8PCy5JtdXkeIPmTJ+wZoQI6k/vDmBvz
         EzcA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798269844; x=1798874644; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=JKDyIFedL5AaSuJRBUF2U0nsZ33x7z7cIsovvH5N4RcoxL/I13hha3gG1zqRCui3MH
         hJdRoHDVqUbyq/PHukiPrE9VEJucV/PHfTDs0jTed6mNxZHmdFF6sWkGvaAzInCuvBHL
         ZjsxnGKkENBSM0y1NqBFePCDlwjFCCe0vJ//TDyclh7Gx4D8jAvuBvRgOYmNdTVhlWut
         4Guow6VzJdQ3HCc9ggZbQfePSWKDHFw2/VtQaIDDFY1tm8wbjXloD7pWZxruFAp8sRJn
         AUqV/9iSe0zNUu6ZggUwIsfEooklICOvWB/dXMHwTQpz1BlIH0wLrcwe7tesU5sRKLRW
         zRqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798269844; x=1798874644;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I5B9nm5RAmTycMG8gABE35O7FFc9XFCTP+VwQKAuSf4=;
        b=N7UWsdbMdUuLQss4JmCMi2Jev2LX0eIiN+k0nM2DdwZD8xQRC4PaOyNin/Qz6UaOFu
         SvT19w7eBnNhN7Ba+CEnGNLFpjPIAWGbhri9IHLTclK5rnoOgDZa2zNLHT9I+eW5LaUC
         kvY3n6GGvPyhx8+yONBuY+nYKFJihsoyB4iv6UvaTpavWMlnZuFtlTaKha1ToE9ieUu1
         c8HjcduIKmN5+qez8g+ADK1T6L4Ik259uNsurqCG5dVIQzqInqCzkKquCQWxyczVpdXV
         OKtu3md14n3B8Fzg221fbZLb4IP0EogoakQhvAe4RZ+tpc2cTcPGftqeaXXYYWitzP2O
         TZSQ==
X-Forwarded-Encrypted: i=1; AL+hErFSv1ZrKATdtFxRX1xa2NstZ+3rzPFsPvWiRRrBXaNzVFfB5W0KbGd+qqqsN6lsl0zF76csd7SNO6U7YAo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEr5bak+a74XnsBjPPpMdv44+oxWDEqeL17OI8/T72WkCWK9D3w
	Xg2IIcTJvjf95jwQfIgXus50C7rlLcUW36Y/uQezshbSvg/ken0uySKTgcpC5e94Gzc35OySMXk
	EQSLtIbVOxucFJbRfSkDdNDIMMq1KV8U=
X-Gm-Gg: AZFdTZf7phNkb2BMm4trcl0hoToDCh6eXTRE1Ef4ihbSgfHsIPo7QsJlk0QE14gSom1
	HlwgA1+FAL7POBXJGy83GzaOsd39WvbOv9Wl/qDrslomv/MZvLSlpZbQydmv9t8Bhwpz+K5evRh
	w2GrMJLuBhxMOgk8qTbUW95OPQg82v8Hqg9tKPBe/CIR+I7z29tMbMCHBiboMUbnCqtlVJSzMOq
	Ct6GEOlf20fJF8OowtSCkxqEpJSYEtwVaaMFDrwejx1O9Rrolfvl7vtAfVl+k62nc0Q06/f92vP
	eFbQj4pXdDVAA3MRP8HGwhsszx6H5hfj5+B30ZAwS7I56F6qghGrJmRkc/JqGjFtidkPbtrZU4X
	fDnofj5UiwGRU4Fp5S0osyqDKE+6Kf42Tl3cbrM6LXxu3YVtoU/T0osyg5mBrV0GF4nI6qyT4Uf
	pq
X-Received: by 2002:a05:622a:648:b0:560:2105:5006 with SMTP id
 d75a77b69052e-5622a081c09mr38075201cf.26.1798269844087; Fri, 25 Dec 2026
 23:24:04 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261223095529.953352-1-akkun11.open@gmail.com>
In-Reply-To: <20261223095529.953352-1-akkun11.open@gmail.com>
From: Akari Tsuyukusa <akkun11.open@gmail.com>
Date: Sat, 26 Dec 2026 16:23:53 +0900
X-Gm-Features: Aa3M54oW9PCAsfXm4RYWj24cH45WGm1VE0QuJ_3j0rD-dFTYghaP4ROH8XhQ_90
Message-ID: <CAKr_iV40R02jCjzfU8JNe9uozKd6c+tJ9EK2RZh3MBsmvhGH_g@mail.gmail.com>
Subject: Re: [PATCH 0/2] watchdog: mediatek: Fix MT7629 TOPRGU resets
To: Wim Van Sebroeck <wim@linux-watchdog.org>, Guenter Roeck <linux@roeck-us.net>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
Cc: Ryder Lee <ryder.lee@mediatek.com>, Chuanhong Guo <gch981213@gmail.com>, 
	"open list:WATCHDOG DEVICE DRIVERS" <linux-watchdog@vger.kernel.org>, 
	"open list:OPEN FIRMWARE AND FLATTENED DEVICE TREE BINDINGS" <devicetree@vger.kernel.org>, 
	"open list:ARM/Mediatek SoC support" <linux-kernel@vger.kernel.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-arm-kernel@lists.infradead.org>, 
	"moderated list:ARM/Mediatek SoC support" <linux-mediatek@lists.infradead.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 23, 2026 at 6:56=E2=80=AFPM Akari Tsuyukusa <akkun11.open@gmail=
.com> wrote:
>
> Patch series [1] added support for the MT7629 TOPRGU reset controller,
> which made it incompatible with the mediatek,mt6589-wdt fallback
> compatible string.

The MT7629 TOPRGU reset lines are a superset of MT6589's.
I withdraw this series because it was due to my misunderstanding.
Sorry for the noise.

Best regards,
Akari
