Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797374789;
	b=gB2FDv6l2oId4zs61ZV7EI8UdhOYqggjct1IX3Q3gEJy8G5az/f3sGFAgS/y0Myqo0k0
	 EAWUqjNvub6xwba1PFOkLSiHDZt+9DRlgZLJapwCO9967qFThme1NenGIkIdhu063w7g9
	 oYvAsTDc0WZSej+0wzDfjEGg2rMTvMmQpbEnfOxZrRnSTE0NGmgFnFxLjHmrwJiA7AAIf
	 +Cez6k33HiJdWs5LkSQhHiBIclFXCQsNIAOVDXVnMlOCTe0c2bvwsqymcMjVn4riq4rUi
	 y2//GLYJX0RLKrY0FZdAq69KXxy5NnmvRruOxfmPEFHS0uhx/PGKBv3Jl9rPPbGpq9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374789;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
	b=VZ0zoJo/DFePDewwJyx8l68M77+j4jki3Cw2i3W1aEMTHouqep3plX6QnebKPseuZt/P
	 skujIhUhytDgUeTFwkdpvebXIpkQPmzFlSghUlDOZ6yJP4S6ND7EkPYhxjG439P+nSf9p
	 549faV6IhU1Y16J4H9Pt7skFopOtMFBmqqwDrAhgsj3VAy4JqyC/YuAy9Fcg2MdyPjEsR
	 8ddTHWigDRmAum6HejCKnk4d2Efm2yoi5OJ4fNj8FhCSgZmc7SXUZ04jxx8BbrGSbpYmk
	 pGS4jQHRp6AvOfhjychnPX098Ms0rN7IHd6DI1XXcwxBT8C/kybRqd1IQ1wcwhMYjhA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.42
Received: from mail-yx1-f42.google.com (mail-yx1-f42.google.com [74.125.224.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD2D606A322
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 22:46:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DFD2D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Nnce2NG3
Received: by mail-yx1-f42.google.com with SMTP id 956f58d0204a3-67990a45e02so1449397d50.3
        for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 14:46:28 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797374788; cv=none;
        d=google.com; s=arc-20260327;
        b=cEVKQinbqpF9sesfiDfs79lb34EKW3owF5g1GmjxzwTmY+wPvC/avU3qtCF4aMoKNF
         HU38zjjjYZKVqxaPsAVEb0LRqgwpTxVjiqflOijPx94ExAAXsWICmStCC/E51sYLqVy1
         2HFsw7j5t+ZjU6kNd1XUD0S/kg7g5WqhR1TvfD4TkVae4H7sfYSVQnSojl18n24/+PiW
         h5ylcfH48QwuFz1d0V76VF+p0TjlCPzg8ujmGktlI1UUaiWHlwMn2VqIHCTKboE/sGPN
         nwp6TjvMqmw3UEcptjWwVm49OOYkEaqhR5WjmrIPnH4/9AUU2wr69iFoQesQRPKurAjr
         NKzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        fh=6UGcZgvxz3TEwhStmxGRBl6enyRs/9Hf3pe1nHmYPog=;
        b=hGFzWnEXjDSDcp0c2i8MCP4t3NDlb4ieOCyZCVNC8hXC6VtORrbkY7QSvobJZ4yXj2
         Ep1Ji+k0ULygNDCFMEHUVFSMFEKSq3XCeUOPmA31lfziQgeSDtAXlWTXCSmqoju6X/do
         rLm/kCJesf8Qj6DYWcIlIzuRX/0TYQ+zcQ5wXDFAehMgfYfZ8atDYIPVnZqOwF9s70z9
         zOpKxOYSUFa2/dj5D+aA3LySJnPcjHb4RfKBXkv5NjRg1LI5yCp2nWrc3Alt6HRGOw9X
         J1kT99T2c2fIW3dH029gB6XD6BfuXq7Qm2rIRvt896BupizYjUX126oufCJtn8LRUv4G
         XB1Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797374788; x=1797979588; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=Nnce2NG33LtMraOG7wi2LLv7RGVujbD8wLAET0vDhbT9UvJ/ydZwS5EI8U4sKEqsNI
         128GSQ6zuFfVm7QD9qf7DoJbSyLEBog7Qw1oTiITms0LJnofK9Vt5tO612WBYFUZK0zM
         vq72AZkhttbybYD+rNOcTqqdAnNoeshMYakvVL+0NTHta8XjqOWHyfp+hzsZWb5dagQf
         iRUi7iEqIgCxhKvw0Lyzare+FbFEmjh3cSA49mN60F8iVI7sQuby99aC9E2C5FZtTzwV
         H91STKTwmkbjy4pKJggC/CTbFPjQs9vzfCEnzO+3CpLEHJHzDalqdgDaE/gBMawoLmqj
         92hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797374788; x=1797979588;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=7YVhkCvxLZFl0Q7yt62issvZVGdgvOx8v6fv1Z8UcXw=;
        b=QZB9cQ35uALs5w9pJeei1FCmXmLzYpFJkbMyP7diM553977wKrJydbl7YO6y0mitfk
         npDXQpi+FFi6+91QDiArTKChM5rB7T73kWiXzjOBPAeGc84u+xbRDUMu6yFck6aeeBPJ
         bSAMtrjejbytnuzFF2f3EvMmmofIfIdFOl5ClQKo7xLgQrMZk5PDG8875g/RBIgXY5es
         SxWvRXLThJ6Bq/zw7V4m0lufQ5E9LV2s0Mu8T/SV3V4CakWcW6GZv+g0YmxAJOiygVGI
         8BYEIipgMNquPs/3QoqWR8QAQYBnsNSzvIWuQfTivP3+2lwzuId9gcCANgvHEgGxZg4q
         ItnA==
X-Forwarded-Encrypted: i=1; AL+hErHHWBGiUWJxW4c+iNaNVYseLte0K9MTutecVUqqJimqGThXHqb37QfqatEyHK6n72Hz18+NbZJc6kSvca4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGFe4VpxeJJcQes6v7WQztff6Fvzhq76Qhav1Hg4at+GumXKygI
	q9ZqOygqWpd3HGPjHllVmXaiQhUVk8kvrM/RHWqeS6Jw/qAV8MU+IP07bm6cVstQwUW+mgfun10
	FYLHp2uTGAyqx0zQs8FXyX/CN4avJoko=
X-Gm-Gg: AZFdTZfrhId4fgvUfY6Zq4s4Bbl6tcWNMSvI4bjYJKbk1xY15EYBBOGjeKP2npHOHlH
	ybENHF+c+R2bzfK6xhIqhMnnsmCOKRcsFNaviv2Z32s0MxEy1ZuiXnR/OqvTvjXiGR/bb2zYSw7
	TGkRgiUI5wDp1+2ez8DsEKU37kmcrce6zpD1LbLhU6D4AP8AY86FipjPC94ntYWPe98ns1s8E5i
	dGsA0tefYGFNM7pl8Fn3Wn6B91sBK7XewxeDeGprgT5yt0j5EM2xRWunN3DfIPOh/17SC3plmg7
	mItzHMyAAopApQ6h/MfumifO7EN0z2n6xCdHp/QkbOyhi8bQgn67QBNGUzlJIITB+Z+DeEMIuHh
	7mB3zaJNxkDkcPereRW4Kob/seXReW7NpOyU9ltEW6L/vvwAknAXF6ZN3IqrwI6wHte7Slnbrbv
	iUejMgKw==
X-Received: by 2002:a05:690e:47dd:10b0:67d:eb6d:7421 with SMTP id
 956f58d0204a3-680a45206a4mr191869d50.88.1797374787849; Tue, 15 Dec 2026
 14:46:27 -0800 (PST)
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261206182304.105150-1-prasanth.padarthi10@gmail.com>
 <20261206182304.105150-4-prasanth.padarthi10@gmail.com> <20261207-tweed-excretion-df315bcd8634@spud>
 <CAMFFDGi3TQcu_hVQ14oGzUjPEU4JUwvaz25jfQLXvvHeT=_2zw@mail.gmail.com> <20261215-handclap-choking-96fa99fa0ca7@spud>
In-Reply-To: <20261215-handclap-choking-96fa99fa0ca7@spud>
From: Prasanth <prasanth.padarthi10@gmail.com>
Date: Wed, 16 Dec 2026 04:16:16 +0530
X-Gm-Features: Aa3M54rF5_6tZr_XJSdDAuvhS26vbrp3uuY4ktxxk0p8tO3mKxTyHqaDUVmkJOs
Message-ID: <CAMFFDGh-o53xgBtgikKpHm4B3NE-cB2aWcxgpqixmBpcrofcHw@mail.gmail.com>
Subject: Re: [RFC PATCH v1 3/6] dt-bindings: remoteproc: Add ASPEED AST2600 SSP
To: Conor Dooley <conor@kernel.org>
Cc: linux-remoteproc@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	Mathieu Poirier <mathieu.poirier@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
	Andrew Jeffery <andrew@codeconstruct.com.au>, Ryan Chen <ryan_chen@aspeedtech.com>, 
	Billy Tsai <billy_tsai@aspeedtech.com>, Shuah Khan <shuah@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Secondly, this is fine to keep if there is a user and as required if it
> is always present. It's actually preferred to be as complete as
> possible.

Thanks, Conor. I'll keep aspeed,scu required in the next revision.
The current lab driver uses the SCU phandle to control the CM3 enable
and reset bits and to program the SSP DDR window. I'll explain that
in the binding commit message.

> That said, if this scu controls the SSP, does that mean linux also
> should control the clocks etc of this device?

The lab driver starts and stops the CM3 through SCUA00 on the
B650D4U. Those tests used the board's existing boot-time clock
configuration. I haven't established whether the SSP has a separate
clock gate that Linux needs to manage. I'll check that before
finalizing the binding. If Linux needs to manage a separate clock
input, I'll describe it in the binding and use the clock framework.

Thanks,
Prasanth
