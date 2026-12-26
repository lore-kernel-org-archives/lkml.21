Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798253714;
	b=JJDapHr8+xvXQfm77gyAGMMPf8Mgm+GvGWzdHs/NDfch8GOs77O7eARdKetmfYvP9jg8
	 5LU5WY26ZOIT1FnJrhovfXKOqjRFfWSW1oBXpBFETygObXxttDDMElAfIytSRcmcqoFAO
	 gMYT5VJNTOTVMRk3fPAFrWno/u9sJwDIIdnObZhLB8auh+Zy5ggnDhslLDbRnWRf5eY3f
	 XHeS8uwg6ZEfbtiihF5P/HP+bk2TDsp+G4vc84pNQ6HfD1o7OU3Me785mgz90vxLtHWQv
	 NntzRXU2UuygDqJnGzc0f2sY5RFFl4s6YNrXtcfClGTDyNyD1WzEMS/LPdlnW0uFxiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798253714;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
	b=pMrB3+fs0J1AfzpN4AIDOI9ps1BlNNqJsLPxewYEimciosOZrdFAUDICcU6uCF2yRWtk
	 284slFoybtNS+fSyMtoOAtr8QkkxVGUZ4c1/v1ePcJ35vWHvpxJ9HmOn6WbkXQhsCThyH
	 w9TCW44ozCKJ6Uye9LqKY+7YvvCUhMssO7NUlP+4iF7OkRrKA5NGVR/yKC2+umBDfUhF1
	 5av06/qZySSFAtkdp5X2R1pTQBqC0l/K4tHPbt+b2qyG4VYYSXEMI69qDi99KVFfmFGCm
	 eoOMMfdrDD+M9mvG6iHVoSI0R0PZ4o/jfrBj73f93EouiGZ21wjK2OkN3UcMErsAzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY;
	arc=none smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id CDC70606A320
	for <linux-kernel@vger.kernel.org>; Sat, 26 Dec 2026 02:55:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDC70606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=APKhxTrY
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1aefd1bf74aso3632370c88.1
        for <linux-kernel@vger.kernel.org>; Fri, 25 Dec 2026 18:55:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798253713; x=1798858513; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=APKhxTrY0nEFNPenHxrJVrY1tZRagiz3nrprKX4SXYqJ1xe0M0phc+TH1m9pBbM/rt
         w9A4oMiE9Xu3Y3xuTyCoRVwkMjFGrMcph63S9NuAlIRIsia2DwfaJohs9KgKvv91H9xO
         8wClzSGsCGXqeSik5MA+sfdiubwndURfTbzEKWLygeMAsVLZwLziFMApoo9pgOzAcJGe
         5VmX6ZDFXr7dtpSsbelnK3oz4Wft/DBjdXvP3JTfKkbJEkHkRG3PLb35gCcbc0A+T9M+
         Kmjug5urQxGo5NUJQmgNbUqZ08gmx68HhaYsHrzk5SRoZuo58T9NF6LPxs5ucvdwsSo7
         iY5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798253713; x=1798858513;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=VaxVRoCuRGUvujNMdpSJaly5UHs/MpPyYnfK/9ycjSI=;
        b=lkU/zt2wa2Lbs9SKUmVgRaUFEZ0t+SItDQkF+Db3I28r8CEDyAq8utabJJZTfcssSa
         U/Zxb/Xo6xC2JhrYu4ATeSlbC6z0sImVWC5KqAq+26LC7mfAOwGMPAEf1ZgRCZfULasc
         2enoPI1PHjUO+GF/TzhALvLVZbixegcwXdWw2Yq65ktbeS494Dy6Lp/mlG+3dbLsG5hT
         uFEBLZq4pv77Eb824uKtALiCeomzAeQacTQEetk3oNlh36p97nHFX4dBSZbO73eGG+Sl
         3nKmSNgNOQOucPyNLNgSYouM1osisMWgudpaKAjAANjJ5WlI2LIyGVldUHLBuSnLJdyb
         Hf1Q==
X-Forwarded-Encrypted: i=1; AL+hErHnBGDiKj8NTEcupkUNajycaf9Q+wuyVZLdWCvHYEoLfOm9dsrJy/DEbrBE949C5KMvHCVM641qwrBOQ5M=@vger.kernel.org
X-Gm-Message-State: AB4q+uH9XVr4+pcVzqjKw34WWCoDrJ9zn6zR9vc0IZn5v0e6mKW7mwK3
	1aUt1+d/deCVOneO+oILGY3p4AH1tIpW0juwVNS8quo5qtMiRucrlPaA
X-Gm-Gg: AZFdTZfKw73/2ZOof1f85HSyN0ch4t6ngDniYukbm3CTztUgmxqAqtH0rcIVPaKazW4
	kkoE9cZtv+9lgg1HjZdfSxFE86Dmixz77KodmO5iNkSt5TheE7+sdoDLowV96T/EsSSQZwPBcVj
	QWDj/Sz5d2iCUto1sDHbWXOPhB9mGbOpvgl6gAO74MqRheLz99hM3FCnV3MSPvLPAMcHzlNjY5/
	NU/H4N9FO/GQ4phLjjMnzRNUITtUFWietXvF1abvYz+cFg2kTa80Ra3K2HEEgN5RyAZf3pR+6uW
	kRNZiehn8V4nzrygCSpBLC4pGZMpbFrY6/yzw3XnTEzdDpvSMKkDCSgqFVxP9hnKRSIhZvBCaWI
	DhbKbWbUH+4IviRy+4m2vLRw/Lez+IWelqSz63MOrv8NMmShOq3U5vsd9E94kPN2d/uuS7/1Pqn
	v1NjidQgTNoplroWd8oSjw9x6c8FA5XQdTwx6o+yYvSPWe6mUWHJrsHnlFZJ1n8gdLBAiMlzsXs
	mLCdpnmZf7TyQY2VtmiGj8JEuEiCS0vegMdIQNC3W29N1zJK8Y94KA66WPV5G16M7QD6Q5vScXJ
	SpWn+I+cvOA0Szfj5pEjv3RpeSAXwEoTwBf1tqY/WSbkR6F7EZPOCL/9ZSdDHo5zg5ULe/XMTFi
	XhiakasGkZpaD6Q==
X-Received: by 2002:a05:701a:6962:10b0:1c6:77d1:15a2 with SMTP id a92af1059eb24-1c9b9c97489mr12806819c88.5.1798253712783;
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm52781237c88.2.2026.12.25.18.55.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 18:55:12 -0800 (PST)
Date: Fri, 25 Dec 2026 18:55:11 -0800
Message-ID: <eea0da343d0b5a05d964607c5bf80088@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Daniel Golle <daniel@makrotopia.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Uwe Kleine-König <u.kleine-koenig@baylibre.com>,
	Oleh Kuzhylnyi <kuzhylol@gmail.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v4 3/5] Input: hynitron-cst816x: release gesture keys
In-Reply-To: <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
References: <cover.1791233147.git.daniel@makrotopia.org> <5312d67200e3251b2be08aef0a726d50d94fadde.1791233147.git.daniel@makrotopia.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Daniel,

On Mon, Oct 05, 2026 at 10:11:45PM +0100, Daniel Golle wrote:
> The gesture key is reported with the value of the touch flag, so it
> stays pressed once the controller stops reporting the gesture code
> while the finger is still down. Report the press on its own and
> release the keys the input core still holds down on the first report
> that carries no gesture code. Report a key only for the gesture codes
> the binding names: the controller also sends codes such as single
> click, and the index fallback aliased those onto the long-press
> keycode. Keycodes above KEY_MAX are rejected, as that release looks
> the key state up in the input core's key bitmap.
>
> Fixes: c87a819bec86 ("Input: add driver for Hynitron CST816x series")
> Signed-off-by: Daniel Golle <daniel@makrotopia.org>
...
> +	error = device_property_read_u32_array(dev, "linux,keycodes",
> +					       priv->keycode, count);
> +	if (error) {
> +		dev_err(dev, "failed to read keycodes: %d\n", error);
> +		return error;
> +	}
> +
> +	for (i = 0; i < count; i++) {
> +		if (priv->keycode[i] <= KEY_MAX)
> +			continue;
> +
> +		dev_err(dev, "keycode %u out of range\n", priv->keycode[i]);
> +		return -EINVAL;
>  	}
>  
> +	priv->keycodemax = count;

If validation fails here, priv->keycode[] stays populated while
cst816x_probe() ignores the error and cst816x_gest_keycode() does not
check priv->keycodemax. cst816x_probe() should fail on error instead,
since absent "linux,keycodes" already returns 0.

...
> +static void cst816x_release_keys(struct cst816x_priv *priv)
> +{
> +	unsigned int key;
> +	unsigned int i;
> +
> +	for (i = 0; i < priv->keycodemax; i++) {
> +		key = priv->keycode[i];
> +		if (!test_bit(key, priv->input->key))
> +			continue;
> +
> +		input_report_key(priv->input, key, 0);
> +	}
> +}

Why poke into priv->input->key without holding priv->input->event_lock?
input_report_key() already filters unpressed keys under event_lock and
input_sync() drops empty frames, so you can report 0 unconditionally or
track the active gesture key in priv.

...
> +	key = cst816x_gest_keycode(priv, tch.gest);
> +	if (key != KEY_RESERVED)
> +		input_report_key(priv->input, key, 1);
> +	else
> +		cst816x_release_keys(priv);

What happens if one gesture is followed by a different gesture without
an intervening report carrying no gesture code? The first key will stay
pressed because cst816x_release_keys() is only called in the else
branch.

Also, see my question on patch 4/5: do we need to keep gesture keys
held at all, or can we simply emit a press and immediate release for
one-shot gestures?

Thanks.

-- 
Dmitry
