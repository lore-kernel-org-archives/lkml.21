Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148075;
	b=Ye4kw0flNbriPuHCGZldAM7K6s8PeiqTdspAPksawl6hW6jf+BoeSAysrCCRR2xImZns
	 VkSHSsFpiYBA1KffjpEJM9n86ebTZOZ5R3B7eCtgq4CVDlJ/wbxZ0S5z2bFrLTbWF6u/8
	 kgriYgMU5h3Xngc+eFrxtJ93EULrtRTNbIm2NX2V2Aa86XI0U1Duk6zeaOYkC9VZYfkvR
	 9NQpGlblk7z9vZo0doP80yzzupo9RjkBDnzzHhJDuX/PkmydN23/uI0Vi5bhX5kxX2L0u
	 IwZa7LpeKuFQS6MDuux1dAg6CpawYMQE4Y9E3KSg8mmoIEtVHV97E6Q9j2eNYv1S3QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148075;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
	b=asSncMWtCGbVOsn646b/617Hq3rn1gAbb7CjQ739e5LNQOvbw6JBl/FsamkXtNbTL5fJ
	 Gl0BQNQCWrTxCo6sYsvsDbz4k0f0ZJ74sY+bRWdCWvSDtkv7GV9nmscG7eKpBuW1TLDU+
	 wN/LNWNoLf+XLmcNy17Bp+GwWvgdOCV4eV9t1lh0dajwPIYUYdqtSEECa0cD1O4JK3itb
	 6EsH7YKSP4dl+9mOhOIE4Ie19YIp7AI5w4PK/rrceIZ58JImOITKM2edWvcxK9+M2YpDL
	 5bp54HriTJcFCLfL3CzyDHH6iTreTmqiZskb31rN+7fr56Pk+eZPY25cqBlkIH1F6lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9361A606A31A
	for <linux-kernel@vger.kernel.org>; Tue,  1 Dec 2026 18:01:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9361A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=n4R0ep1c
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-490d59c3edaso8278389f8f.1
        for <linux-kernel@vger.kernel.org>; Tue, 01 Dec 2026 10:01:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796148073; x=1796752873; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=n4R0ep1c0ZqMO/VtbECz4bb9vwskxUD5X2bj1dT8TLvFQf4d8HNdTePH14GTyt/LWu
         KXPn8PmBXJ4PAjtnSLbKD/DVsbwKC2jTEw8IBnH4PswgPQ2wzoE3bffdNnAeDdDRfviw
         laIVw55gMcTupzXrT8LdxpqXt2BxtYl/dSb4+nvqbFWAsET/vEEWvf3zp8joHccHmxa2
         P2jeLGMdxK1jtgGIdyJknrgISsWx6CawSPE8m5hp4TmqH2kMLjn+OO2K/lwcBAvyXjvU
         dHktMXkDrmAgBPJZPt/NZ4YM+Mno2OToLi4aiRo0lPeYpuleJD2NbHKTiO3Up3uIUC3W
         V/NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796148073; x=1796752873;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k52KFSRUDFJ5sX9DP8lRpLMlEbXiUA1zhHAzU4KPKJ0=;
        b=g02G6qjUg5PPXJ2xh217Som6PWNBDo1ct2F/aLSG6XDZbmmiTaqAJpvvmXcA4/90lv
         f/McEm62H1Yj6KTUlWke8+LBzTDB4JJUHv/W3GtueJXCvy9H4Cx/TF0BO7JATqKksgWd
         mxMFfQizZ7L/ikdL7l808Cc+HtcWmA7qP5l/8XKk65sQ556McqZ3mdCmvvFEdC1zk9ZV
         iCPR/CipxRy/e9OsFcMCsjDAN5d5PGBG2uZ9tf8DZcyksrPEsl05BPsVwTjhxM6ppyRk
         IzOqeKkOpcWD68zDeHz/D6wYZyHqN0fn+v5GvCfmv0nM8lQMwecl7uyqxi2IVWRaTasT
         2rzA==
X-Forwarded-Encrypted: i=1; AL+hErEYIKdoNqmd4yOytD69ms7szq8eRgQz+qTq98D3Lg7NTNTw3Oo4VCbZLtNqlDb097sBr5Tv33QEoUKnKkw=@vger.kernel.org
X-Gm-Message-State: APuU4Z8M6u603eUVSfezn5gruWsuWzhWFYgmwMBfMA4iqyWnHYmaMgFe
	zzftTcE+wIFfJB558gZIxiLtwRAK62fFBRX/3XfZ6Ggvf3rSN/0UAaUj4BlLZnX3+n8=
X-Gm-Gg: AZFdTZdHbvymTZCIy8VbIXt/oYG2Ts77o0uGlaBaOiiWZ5xr6Bi+VRj3J+O/6ws9uDT
	y+8JN8QLOZapMtCq6e/qbj9XCqEI08TG3RuV5ZLYgj0hCnO9COgF6c8zuGJk6fh3W6wssXDvNfY
	jpbAVeYEU6J7QlIVoAskerviDs5yEX/J8uoXqYbuxQ3zn6Tc0MoexJn3akn0FdRjG/I6K75nQ5+
	euFuyuQVzyyrnxwQMGA4vSW3C/XUBfNWBkzbefK4sZUlX7A2So2ZUKDqu/MQH9w4zKd/zy+PqhL
	E34XEkNix4WZaFKDbuyIRb5wllx4pxzR+PC+9pSmlyTdcO0INYsGOMsc2InoUEqlKfLHCf2Bc6P
	POnpNKM+92nfTIl7oakMMBMFESByJbDcgDHLVSBUodDNfqQxcrt1kxxlXvEhsQCE5CzMxA9dQZZ
	85jJh8LjXduES3kN1nzsKDOWR/YxAhgZ4febQ0iu1d/kYjWrJ5XnHnZ1HxCOkshNOzIL8Di8DfG
	6zGuI3EZBFqKskKyK8Et4F88YWNqJJ4TLtyY7seYHW7oHEqeuBZcN5LvIfEUr9bf2Hi6LbbS988
	9VMxt2ehjWuScG4Nd1DOr3S9BJzoy5y9WSHEAFg=
X-Received: by 2002:a05:6000:2288:b0:4ab:1d39:92cb with SMTP id ffacd0b85a97d-4abab6de737mr68906824f8f.2.1796148072963;
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Received: from linaro.org ([2a02:2454:ff25:4f10:dbbb:7544:9b05:5bdd])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm60491484f8f.45.2026.12.01.10.01.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 10:01:12 -0800 (PST)
Date: Tue, 1 Dec 2026 19:00:55 +0100
From: Stephan Gerhold <stephan.gerhold@linaro.org>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: msm8916: Add mdp0-mem interconnect to
 mdss_mdp
Message-ID: <aw8LV05wdcpOf5St@linaro.org>
References: <20261128235912.978710-1-vlwwwwww@gmail.com>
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
Content-Disposition: inline
In-Reply-To: <20261128235912.978710-1-vlwwwwww@gmail.com>

On Sun, Nov 29, 2026 at 02:59:12AM +0300, Vladimir Bely wrote:
> MSM8916 already defines the bimc/snoc interconnect providers and the
> qnoc-msm8916 driver is enabled by default on arm64, but the mdss_mdp node
> is missing the mdp0-mem interconnect path.
> 
> Without it, mdp5 logs "No interconnect support may cause display
> underflows!" on boot and does not vote for memory bus bandwidth, leading
> to display interface underruns (MDP5_IRQ_INTF1_UNDER_RUN), vblank
> timeouts, and subsequent IOMMU context faults under memory/I/O load.
> 

Is that something you actually reproduced or just a theory based on the
harmless log message? The current setup has been used on hundreds of
devices over the past years and I have never seen any reports of actual
display underflows.

The reason why it should work fine without this property is that the
MSM8916 interconnect driver does not have .sync_state() defined, so
effectively we should run with all interconnect clocks maxed all the
time.

It would be nice to enable proper interconnect scaling on these older
SoCs, but in practice this is a "all or nothing" thing. All drivers must
vote for neccessary bandwidth or we'll run into bad performance as soon
as the display gets disabled.

I would expect that adding individual interconnect properties without
enabling sync_state() makes no or only very little difference in
practice. On the other hand, it adds yet another setup that we will need
to support for DT ABI compatibility later. The current setup is easy to
detect because there are no interconnect consumers at all, merging this
patch would make this more complex.

Investigating which drivers currently still lack interconnect support in
msm8916.dtsi and adding support for these would be much appreciated on
the other hand. :-)

Thanks,
Stephan
