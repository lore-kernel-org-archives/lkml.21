Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798516524;
	b=Ej2eYY08xxn2AryiboRXqWB+mok+z+kcv89ypVoLyxMofH4CQpZh2TkIclrq0YMoyzYS
	 2Z6eMyILqlUOLqwNv7QO4tvrBHLMzlUTMSQCwxhrZAZXiU/vXJV9IqyWbi3MfCxo5ib2I
	 CuYaV3Nduw+Wr8sI0U7DP1PkuFHaiHDhwbmsod4JOU8VvvggNDpJ8Wd4KHLRWhKXrMaXW
	 96kNGZhzZf99gIIXFcMdupPmz6C6krn2J1A5PmHytRTBdNglhMU0NfthMHpwNTDRnm676
	 pWFXQXTkq5gjwk4cVakarAWZS2z28HCRD6AoxInXhP9u8jr37ge1jfnQWA3L2q+eMgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798516524;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
	b=qZ7VvusZPdvMXWCSEi7hPNiRoEPGI8Ui6R4LUCP7kulOAkmhJATN8qz0+CeKU3HoZjph
	 7uuyqFDLZ85aSUI5C4w2lyyNNgxTrm+ELgp9+ngOkIU3/l/YU7R6i69ZeEaqJvPq8lMhe
	 mr5h+RE0pz3mYS1kV+YbTlkqTlGJ+sKhqFk5n3jStmTQyN+aPlGhwIShknorTBKqehSqz
	 0gnsjjlgBXXbCmPBqs+UOw790h9vO/TpOyQZOeS/FDFgoUi9/nTTKewpLBKZ8r3U3C4NZ
	 p11igb34AJ3ENRJpf30tnUMo8ISFCqyFXb8y2MTVxMHuHyMNWuiIbB6NnXfTvWXoiTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wkennington.com;
	spf=pass smtp.mailfrom=wkennington.com;
	dkim=pass header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2;
	arc=none smtp.remote-ip=209.85.215.171
Received: from mail-pg1-f171.google.com (mail-pg1-f171.google.com [209.85.215.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EFD606A31F
	for <linux-kernel@vger.kernel.org>; Tue, 29 Dec 2026 03:55:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EFD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wkennington.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wkennington.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=wkennington.com header.i=@wkennington.com header.a=rsa-sha256 header.s=google header.b=bHTaenu2
Received: by mail-pg1-f171.google.com with SMTP id 41be03b00d2f7-ce1b324c772so3237435a12.2
        for <linux-kernel@vger.kernel.org>; Mon, 28 Dec 2026 19:55:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=wkennington.com; s=google; t=1798516523; x=1799121323; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=bHTaenu2XXm0ZhxLURygM5erAQZQSzPKvWpHG/eO19owcCGblDK/m58b0HnCPn/3E0
         UQlQ+nLH/Dt/PtqTEcVmxkcrZsr3oLuNWl0jGYMJ04eSNbooBNaqEAP6Pbgszd43k967
         cm3WVUScSu0SNWIs6tr7d2ynZ7fDv7yLBlzarsdNNXGBn8GPbL5HJmnBmfWCB2VrS8gP
         GvgodcNRdKB813AA6Rjf7nq+CHVX7N5tBcOG06orOj35xePtq3Ls8OzNBCZ/SzbEJKcD
         an9tEI3TeE63Yv+wUfwd3kwhk6ExDQMUMEF1kw8eEajcXIvSphaAybC87ees2T2nc0Go
         n3Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798516523; x=1799121323;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WL3ZxlgwzQ7LmdQPltJPaQywZwLeFR1YDB8VFps4wmc=;
        b=UT8IFqodznzEGG0WOEECqj3AYefF1aBydxxlCX8dqhazDqyUasDHKC67THDxjdIJyG
         xALXGvZQg5n8M+AFHLfoRGfwP54C0UwFiV4LsRp7hEkRqLxq+SscJLUG9k0mZHZO6mo3
         tsC6AxRhb7HzdiLhCKoIIePuHHhCTu1vM7MP7HUwwKKXmruuoShEMVA4uwasluYtaAR4
         NN0r5cPomJWZv1HX/t/yP0g4lSLB5gn1fTaHF5sufNuDlwOfZxgTpIURdv7R5tUmT7AV
         1U2xaMrf14mCJpRY+OCFVZcjW2aE6qQ6CPHYrwYCBvpt5T8+Ji0+kBefkoVpf1u9ue24
         /X9w==
X-Forwarded-Encrypted: i=1; AL+hErEnUOLxjm8hm6PQBvERw0CTRTw8N8UpD0UUb9bZ0d4MeBOlOnJpKFNXT8inmgGX3TdQtccpDo+TvJfo4M0=@vger.kernel.org
X-Gm-Message-State: AB4q+uGdBK76tQhwfRG8zHSC3etCB7ROJ6Cf13Aiv30CFKPBOyEkSs3I
	GZQZHoCCOETanALUPDj5TlND1irkTsfqFuqx6hupE9ASeJPKHycjhQURcae+W5cVnBg=
X-Gm-Gg: AZFdTZdrYXcEbWqPD0pckRkF1wBfwNHbJRZiRHZoZkNoWcS03V2cnNzJZB8xODaeovj
	2sGxFCFEb9HMiecQBD6RgzhOwYf4u4I9JZDoY5WfFP+EKMcbxEFbGmvnY1xO6ew5K0k1OZbpc0M
	bWbp9+qoEu3zg/RWvt4wo4axITkDZ3cVzEnJOwwL3bsUXfu2isfrLayFe1deuWe7kpOD4zDfV2D
	wmhoNvVrfUl/n/Y8L7c23rzJtod9kgdc43u+TLZaiAt5BaUTLEmu+p6qGM9QS4qvxXnsEt0btN4
	TP7tE+2jJHZuXzPvJb52ltxaFqu+DUlQm9jTjRJ4tSbeVo1/k42dv1EBbzE2OpmzH0k1R7WwJam
	xtze0LA2+A4MFuTh7Kn2uxsSO4dga3lw7rQ4P0suzM+feJt/58Ill1jbvqxokvxmz7QysGo/5Zp
	ITzghQw/Y398SFZdSQaYD2tzL1Lu4s2HMKxgjvZQTCmiUibh4i6A5VUSpK4WysrplBpkXQoiPet
	gtDcYYDZbCge8ct15GdWvTfraEaanXvkDeCSQAI+3hLGSJcKr/+UcnesBRyz+AYSZfGmY+mlT2N
	gkr7ofFuxqynnDCTLGLXYxZUt0zMwBSudXRnzcBxB3IyGO+RpxIhALAuBVoQqLpYjyqWpX2TcNo
	itklPFgUjK/3EjbmPVWRuQ7MZZFXLF8kSRuM=
X-Received: by 2002:a05:6a21:8b0a:b0:3e9:27a0:e9bf with SMTP id adf61e73a8af0-430dd0373c7mr20583825637.23.1798516522931;
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
Received: from wak.c.googlers.com.com (115.163.82.34.bc.googleusercontent.com. [34.82.163.115])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm5626792a12.13.2026.12.28.19.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 19:55:22 -0800 (PST)
From: "William A. Kennington III" <william@wkennington.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Ryan Chen <ryan_chen@aspeedtech.com>,
	Joel Stanley <joel@jms.id.au>,
	Andrew Jeffery <andrew@codeconstruct.com.au>,
	Billy Tsai <billy_tsai@aspeedtech.com>,
	Jacky Chou <jacky_chou@aspeedtech.com>,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-aspeed@lists.ozlabs.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: clock: ast2600: Fix PCIe reset definitions
Date: Tue, 29 Dec 2026 03:55:21 +0000
Message-ID: <20261229035521.2429642-1-william@wkennington.com>
In-Reply-To: <20261224-memorable-numbat-of-drama-f90683@quoll>
References: <20261222205600.1-1-william@wkennington.com> <20261224-memorable-numbat-of-drama-f90683@quoll>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 24, 2026 at 10:42:36AM +0000, Krzysztof Kozlowski wrote:
> > Fix the bit numbers for ASPEED_RESET_PCIE_DEV_O (20) and
>
> These are not bit numbers but ABI. You need to fix your drivers.

To be clear, because we used the same bits for the DT ABI as we did with
hardware, we now need to do the remapping in the driver because we got
them wrong initially?

Sending this remapping in the clk driver in v2.

This will unfortunately be confusing as the Aspeed SDK kernel [1] uses
the remapped IDs already for these device tree bits.

[1] https://github.com/AspeedTech-BMC/linux/commit/77459a9770ffa45af9106b257bb1938700d6e7f4

> > +#define ASPEED_RESET_PCIE_DEV_OE	21
>
> And where do you update any users of this? If there are no users, that's
> not even a binding.

I believe all of the users are from non-upstreamed SDK code. I know we
use many of those drivers in our downstream tree which is why it's an
issue for me.

Thanks,
William
