Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796079376;
	b=XMDd/8S8nru7IRbJaxjUmOWNNirABg9mbBVMYo+4SycCVuEuY3OwQdxnXz3f+LBwuVOa
	 x1aXah6EqNEnO7WvvedKPxg8qlENlos+WvORdwAtGJp7kWekMiTa1tpRdZlWxNRWMlOt2
	 zboXAcTchpoxQnAfQgyqEmSsWlX4maw9PHgzRNXpz16fqNtiWdLSt9TzsQUyj52uAswMP
	 HdeWcal3R9yTMFlJdRxg2y75WsvDoFwW6SVuyPbIYQYz0Q0f3iRP6VtISJshov8KMHYcj
	 /4Cy+hZxzLVkqIOOp7l3+u6nm2cyjKBNlkK13MHv5MJspLDPwIKQ/8lSalUSW22saXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796079376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
	b=PxGfStTUjFrN1l7gOBJlSY+Ghfvwt3TfYlqZGEFgzMncC3lL3ClbEqbxIO3oighH7DX2
	 4YWOnyncQBgTuqg6xMbty/x2HnfHBXioZV71jikLyWZ30Go1SO2oNzleB5ZIJF93cJ50o
	 lYw7chz5PU0ho7COozX28U9CLWOKzTTX2ilIjMyS1Zq7tBPDfdRVtbOC4sGSfAyLJhxEu
	 Ir4W7QxEWcN09mMdPWKAYn6nGKO7BMC4n2J6oFQu32RCjMkkR7j9BXiX/dlz0I7OD6mTN
	 mdK8xpBhFcblpkhTSkX+tTPI3emIY03q25Aq0Th+W/LYmEcaC23H5BRYDfkTk29OVDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ASl7w6wF;
	arc=none smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 474A4606A31A
	for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 22:56:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 474A4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=ASl7w6wF
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4fea434bso10380187e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:56:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796079374; x=1796684174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=ASl7w6wFO970a3mBcNv0wfKcnTe/FnbBLqptUWvqxLXaphnajtjs8h4pVden/+LPL2
         1ntjM96oqf8KQcxQ1EDsIhUzOqSCFWGJuHgmqjvxkduqn59DaPK19hN48dYMgb8GiJFa
         wkraHCF5wrIIDjc6sKomVNS7hyTOtRsCfdgSs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796079374; x=1796684174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cvFFBw9NUma12KRsntRKDApMgb7jme1dvWgXG2E1sUQ=;
        b=tBjlWcLZ8Of4ttUbsHWRv3dMKXnixe2STBGoCpV5BGQO7ie5Owqw6h8drvREhulXrG
         int4458QKb9r26q/YiSKFsgNREw147hoHg+HrLlyCrW3lY0IZwL+7+wJaY0rRBAMvkpB
         V2tqbTa4dqPtQh6gTFokR7r8Wu0/fHSaoH1mITIxsAj/ngGuftr+9a7HpnrTntKJNhjz
         Re3sb+XhZXPgSmF/wMdy2XV5Lw5lzuxesiOsI0yU+XNCufFXWwDfHYuePRLRNIWV0wVu
         F3gzUSheT6CW8RIlqkM8wwq+1rpf/J3vx0us8u2sTVFv16GfbGdX9XCYAu5ZDvFwToYv
         JtYA==
X-Forwarded-Encrypted: i=1; AL+hErFAVkAJqjOb94l6M8ieEo4gI8EzJi0Ta/J+zwX6hDKCRH8DukRiT82EFQO5uvodF0U2XUVOoZ1B4dIrZ/c=@vger.kernel.org
X-Gm-Message-State: APuU4Z9xl4/gDg7TfBf6/5tAwTezqSfWd5PhH4WdMG7CRvLXlW3zSvOY
	FZjT9EOeGT/CtD2wTL+H+qBWsrxQRGh0CfW/3kknKiW3m2GdonM0k/MBNlWz4paShMIfqm4GpRZ
	ImVHwm2ra
X-Gm-Gg: AZFdTZfTaN+Qq71xeX9JkFVKsWB5Cm9kBZsyM6te2VDl0kz6Z8nLTgqKUA37OzuUsf+
	cT1UTAu7rlppuxg43J2uC4qoOVUTYl+Cloi4mQhVFvDsDvvcyXn0NXrIvYpeU6XyXCnF3ZAsf6O
	4iwvGeHvPvRMacCZthDuX4CZtyc1cXCQTh9FDPpq0JhIYzLWvmv8uPaF0vu1bDcONpq9m3v8KpH
	os3Gu9D00x+fvkAnK3BSykXYLVryvNb53QaOslZqJKZLIWm07MezSVb8SPjoVWZQ90h196qIV4x
	RZ18KR8yzf0PQEdZ6b42m+s0tb+SdRjxbo/NN74dhcms9N1M8MjFTe7Sm5cA/Y0fA9NTO5aRXiM
	zXOOH7NzY4Y6GFPfKan4TLn/xApPTMnWZkJi1am0ixGziO/609aWJrd2BiVr2sx1/E+GJAkMKrT
	EuKiybRTd7QVr6oMdxM2LUokiVj9MOZMgxEqL3FBrLPEMwt8HYYR6iDITU+w2TnH1cOs6CjXPM+
	YxE6lPDpL6JQ2LCevgAGUvfY8IwGm6ShoTZP8ydfbXgboXbitxQGegjveXAoZkfKfV8jK9xuFAH
	BuUiMsrIZYW+7gVHMvLoQ6q7xU9I2Ij3yDSBbj7OpeUiRY1PLqqar2sXkzBA5oMVFk6f
X-Received: by 2002:a05:6512:2522:b0:5bf:c94d:4b49 with SMTP id 2adb3069b0e04-5c1b7bcaf55mr9303496e87.12.1796079374553;
        Mon, 30 Nov 2026 14:56:14 -0800 (PST)
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com. [209.85.167.48])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd04327bsm8727226e87.51.2026.11.30.14.56.14
        for <linux-kernel@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 14:56:14 -0800 (PST)
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5be4fea434bso10380183e87.1
        for <linux-kernel@vger.kernel.org>; Mon, 30 Nov 2026 14:56:14 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErHBwk2EKGS0tj+tP9Q/BZPJgE6xBHOZFwibM/qE25Y6BM8Zf2gjHcm8cJEZWoitMC4k9dgY2lQdHtlGG3Q=@vger.kernel.org
X-Received: by 2002:a05:6000:3113:b0:499:527f:ce55 with SMTP id
 ffacd0b85a97d-4aa5ab78750mr87878471f8f.27.1796078911753; Mon, 30 Nov 2026
 14:48:31 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261113210918.356261-1-dianders@chromium.org>
 <20261113130858.RFC.v2.5.I1683fb18dd1cb29680af5efb2c2d3c3f539af0f4@changeid> <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
In-Reply-To: <c3ebad86-3421-4941-bf64-e400dc8f14eb@oss.qualcomm.com>
From: Doug Anderson <dianders@chromium.org>
Date: Mon, 30 Nov 2026 14:48:20 -0800
X-Gmail-Original-Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
X-Gm-Features: Aa3M54oVtwFpV1BjmhnosWdZKgkOLNAKOr7D5qThX-H3WY7nrZl05pl_ud2TjQU
Message-ID: <CAD=FV=WJ_JxYQzG9xheoUdfOV80fC=AcWsu3CTAN-FTfc_YFPA@mail.gmail.com>
Subject: Re: [RFC PATCH v2 5/5] arm64: dts: qcom: sc7180: Add
 sc7180-trogdor.fitconfig FIT config file
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, Michal Simek <michal.simek@amd.com>
Cc: Devicetree-compiler@vger.kernel.org, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, linux-arm-msm@vger.kernel.org, 
	Julius Werner <jwerner@chromium.org>, =?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	linux-arm-kernel@lists.infradead.org, Simon Glass <sjg@chromium.org>, 
	Peter Griffin <peter.griffin@linaro.org>, linux-kbuild@vger.kernel.org, 
	Tudor Ambarus <tudor.ambarus@linaro.org>, Chen-Yu Tsai <wenst@chromium.org>, 
	Will Deacon <will@kernel.org>, Nathan Chancellor <nathan@kernel.org>, Devicetree@vger.kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Nicolas Schier <nsc@kernel.org>, linux-kernel@vger.kernel.org, 
	Saravana Kannan <saravanak@kernel.org>, Brian Norris <briannorris@chromium.org>, 
	Abel Vesa <abelvesa@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
	cros-qcom-dts-watchers@chromium.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Konrad,

On Fri, Nov 27, 2026 at 4:13=E2=80=AFAM Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 11/13/26 10:09 PM, Douglas Anderson wrote:
> > Add a FIT configuration file (`sc7180-trogdor.fitconfig`) listing the
> > SC7180 Trogdor family board DTBs, allowing the LZ4-compressed Trogdor
> > FIT image to be built with:
> >
> >   make \
> >     FIT_CONFIG=3Dqcom/sc7180-trogdor.fitconfig \
> >     FIT_COMPRESSION=3Dlz4 \
> >     FIT_FACTOR_DTBS=3D1 \
> >     image.fit
> >
> > Having an in-tree `.fitconfig` configuration file for Trogdor produces =
a
> > FIT image matching what downstream ChromeOS build scripts
> > programmatically generate, makes it easy to use `fdtfactor` on the
> > Trogdor kernel image, serves as a template for future Chromebooks (whic=
h
> > could encode board/SKU matching metadata in configuration match subnode=
s
> > rather than combinatorial `compatible` strings), and helps community
> > users building upstream kernels for `sc7180-trogdor` devices.
> >
> > Signed-off-by: Douglas Anderson <dianders@chromium.org>
> > ---
>
> Acked-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Thanks for the Ack! One thing I just realized is that I messed up and
totally disregarded Michal's feedback from v1 [1], where he said:

> I would consider in this case to put it to any folder. There are a lot of
> dts/dtsi/dtso files in qcom folder. That having subfolder would be IMHO b=
etter
> structure.

I don't have a strong opinion either way. Do you? If I put it in a
sub-folder, do you have an opinion of what you'd like it called?

Thanks!


[1] https://lore.kernel.org/r/fed9a5f3-8da5-4755-b75f-5f9ef22b4388@amd.com/
