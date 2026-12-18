Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797613236;
	b=aM6ma8IQ4i/Fk7Zrfjpq2egkCJTNIkfUrleuNDT1iNRHsXdloH3rTFO0RP3YhSVIUurI
	 hurBFa+hJOC7t1LkbOEtiqe+wSoNkQKXtY03xNFkQAoS8uNP2rjybmBZMLF3HcBmVeuYX
	 0B0LY9icZcJ6DyWc6P1UjKq19uKf+sMYp0lrdgTwHioojhdItBmakNl7cRbKYkGEDZbHY
	 Ob/Y3axPuwfxW5pas1bkXVHnoVXSbcOb16LNeySXnArBbN7tArX3ja5CuuUJoISp1lJVZ
	 VdnYRwOUpv8uJGcwjkydXVG5JFeLjMHUkZbor8I4zikPvizqPhjel2rk7NVCz44s5LQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797613236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
	b=U+w71xMFW7BLuvB1To8YyULWmRKWzah2+u2uz8rIfFCdQAa6grHXDZwO5VcOCX0tmsAX
	 h94FN/Wkw3dEPsq2QUlIL44/ImrkkRm2OgU4daatJe06vyMxMmvyV3IsYiSFDuvQOM4B/
	 SKKeH1NBUMsfRmMWEunzjsaY2ZB3PWhIgDO3n0693XG5rDhaHUkUC9SeKNTEdm5L1p4Ju
	 mPzjbrmmdpeLocYULtWXeoF79vxDe614Slabu3MhcOMmwzpX8Y665EOAkOwa9q0VZAyI2
	 s1hBPH9HUOmUsNwzZAF6RV7Bhy5/MXaGdYx0NLbFLvwSOf8bu+F8OrQHFL+M4EBr3lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2c0JI5b;
	arc=none smtp.remote-ip=209.85.216.72
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D86606A334
	for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 17:00:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D86606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--rathodpriyank.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Z2c0JI5b
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b959e3574aso1753497a91.0
        for <linux-kernel@vger.kernel.org>; Fri, 18 Dec 2026 09:00:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797613235; x=1798218035; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
        b=Z2c0JI5b4ppkxnYhwdgKMxGkpOi5dDjC05isptR7/tE92mFsZHKAOCBylri51g9ODz
         Ry2m3/eo0IYehNGlHjSNg66FydsRWxPGkB0YeYIHP+jq5wN7KDhTxxGnFYaPhay2U+1L
         g/KBicDXwKVe6XySqH0a3SXQgEeA15ZDE8rVJKJ4smjxGluLHx1nhOGUEv/qp30iX+Uv
         zRW5LjP5C/iEGWf0xJwGncLfXSEHfC2BMod20mlxeg/iYu7/PaAfd0yaRt1pV12/WLSG
         6cl2KleoXW/A5B83LvAXBjjrEU/LyITGelvMykuUeON944bA57NpZ/qj21CgKy1SB2im
         l+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797613235; x=1798218035;
        h=content-transfer-encoding:content-type:cc:to:from:subject
         :message-id:references:mime-version:in-reply-to:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gi12wTHR+6TjFcr/Wo1cbdUjjLzw4PC7Q/ngZHLd6dE=;
        b=hog/Mfv14OgkGn9/5ugdSNJ7aWf1zeW0hm/ATBg3i19mmD+/m+KnHe7P1m57LTej2e
         tX/L1F2qHjJofhYaP35z9yxdCCaJ93le1vUGyGVCzNZmRseBQ+MJ3CKpWhbRtRXDTC0K
         ITjJb3zBv5NwoEC6G/I+C9QTr5OibjI+XbGA1OOv/2TYrqK/zGNw3EjArtllBulYfO6J
         KFwptDrzxsOQtlmB2wKbsM5mw3zdc1ZvegyQft+W4ABja63kHlLR3bxQ98Cuj6WJrhDB
         SQfw07nwKKKX2guseZ7IQSO2giVdkZ5D1u7c9rEMppK+BofEO9KjhRizTDko2GrabY4Z
         paxQ==
X-Forwarded-Encrypted: i=1; AL+hErGzI0EKizxFarr3SVbJf0k2BPwLVmN3ILrFGwnb0aKX3JZIskGexE5bkoHyNKQ5tB1VmiXCIfWETviuGgg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFpZH8EuTG3RflfJrEbC+LFHw0PUFSQipiZwyvO2hdN7K36y6gk
	yp24wZrxFJ+aW0a6dczeY4YP8ZatViBFF3Ahd3tYir9SfFHMtBo7CO61kRG9LOFMCBtEd+migD3
	zkv1YtPSp1Y5fWgKysJGRxzgEEFp0I3J+CQ==
X-Received: from plbmz3.prod.google.com ([2002:a17:903:3503:b0:2f0:fe7f:9bf5])
 (user=rathodpriyank job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:2604:b0:3b0:9e2c:9b5f with SMTP id 98e67ed59e1d1-3b96fad1272mr4455792a91.2.1797613234844;
 Fri, 18 Dec 2026 09:00:34 -0800 (PST)
Date: Fri, 18 Dec 2026 17:00:34 +0000
In-Reply-To: <20261218134501.3198-2-sieberf@amazon.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261218134501.3198-1-sieberf@amazon.com> <20261218134501.3198-2-sieberf@amazon.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261218170034.1260913-1-rathodpriyank@google.com>
Subject: Re: [PATCH v2 1/2] PCI: pciehp: Power on an occupied slot whose power
 control reads off
From: Priyank Rathod <rathodpriyank@google.com>
To: Fernand Sieber <sieberf@amazon.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Lukas Wunner <lukas@wunner.de>, 
	"=?UTF-8?q?Ilpo=20J=C3=A4rvinen?=" <ilpo.jarvinen@linux.intel.com>, Shuai Xue <xueshuai@linux.alibaba.com>, 
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org, 
	nh-open-source@amazon.com, Hendrik Borghorst <hborghor@amazon.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hey Fernand,

On Fri, 18 Dec 2026 15:45:00 +0200, Fernand Sieber wrote:
> At probe, turn on power and the power indicator if the slot is in
> ON_STATE, occupied and its MRL closed, but reads power off.  A port
> that reads all ones is not occupied and is left alone.  Then clear the
> presence and link changes the write may have latched, so they aren't
> taken for a surprise removal once notifications are enabled.

Looks good to me =E2=80=94 the MRL check, `occupied > 0` guard against 0xff=
ff /
-ENODEV, and pcie_clear_hotplug_events() after turning power on cover
the v1 edge cases cleanly.

Reviewed-by: Priyank Rathod <rathodpriyank@google.com>

Thanks,
Priyank
