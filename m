Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797178521;
	b=pa1kSkWmWnsg6nX20y6SKVNCubAmPw2lIsaKkKNc/61xt8lZqffSh5Ol7s6fOirbFE/j
	 +S99BkuNJiJ2iPTZvmKwxJcrxfdEVcOHcPcGThNB2Jhq6b6+olktnbTzo9xul5nDyb8Hx
	 MWYAgfMI2IWjo865kjeGvlbRZeGl5yf6J6w7ua2mAOQ54mYWGnzwP29oSOM3h379m/0IQ
	 9vEQMWnG3o8dLPL40UY96VyJjx2lvGqDb8TWk98cMwOUbxSHMNahfQ8QpBntJfV0oalNJ
	 EhGU2wlyTJrS6wn8BpgRMKaGDZW4D2FlTVGFkhBEfhaw4vRfEoXyJjQk4bBkO4HufHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797178521;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=8HkEO+4NC/IBo02VxukuwilEpX4gkGlr3jLzJjN7+GQ=;
	b=VYJtZhNlqe/ufyYbyJeTXZj9RxWrKi9uvYKMD2juLgS5/ICMSidj8bSC1ZrQLN3+HvuD
	 sXEeO3Law+6C6PlE4shUF+cTAAbzwzrMMsXhTkJViqKexLT4oGDFZ+1ZpqHh0fSrDGJBN
	 N9V4ygnm0lk1XFpDOv/6USiGGSfbaCFjm+/PYvVZzOcnVxjPXxq8zO2jbTfQRhy5wNBh3
	 PLB1jjh9ufnmDM8Kxw2GVVgLckfMEITpCO1d1qCyVnVBWDyzwNxiuHmOaPcHz7oRTVeFK
	 Om4dIpMzkrpZZgqkVHkcZan9HoB1igHjPB3ETzlEgTN6bJ/QXpT8JwLMeMef1OFSBeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBNCHiAv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC14C606A698;
	Sun, 13 Dec 2026 16:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBNCHiAv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 914A21F01569;
	Sun, 13 Dec 2026 16:15:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797178521;
	bh=8HkEO+4NC/IBo02VxukuwilEpX4gkGlr3jLzJjN7+GQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nBNCHiAvpv53rQMZLXaKuEZuUCmePwltP9g9a8kZYYizf7kbEhQpczhrmYDjbq0wW
	 8eipCnm6gXU9qD2AVUFKEI87qjioEBM7fw6dGb5iMUyv7/mGitkxubMTSsj2KkZdnD
	 JOXAvCZL5O+XVssAwUASRzdBaS/z7RY2taeZgi07UOlLFPjYm9KE61f8FNJkVd7hiQ
	 q3RtyMZG34Oj6nJSVJParLmxENh7SAhHy8kg3+0TiD1MkY1fzHY84mXax/CBgqOgzt
	 hXjqjuuWh8UE4Jd/MK9ADpPb9JcS2zooJrUYLIWRGB7TChNHDidtDb/hs7AKDc7bRd
	 RHh1UYVuHrIkA==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Aaron Kling <webgeek1234@gmail.com>
Cc: linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC bandwidths
Date: Sun, 13 Dec 2026 10:14:52 -0600
Message-ID: <179717849293.1234987.11059694514161757511.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
References: <20261209-sm8750-ddr-bw-scaling-v2-1-809197124146@gmail.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit


On Wed, 09 Dec 2026 17:43:38 -0600, Aaron Kling wrote:
> Add the OPP tables for each CPU cluster (cpu0-1-2-3-4-5 & cpu6-7) to
> permit scaling the Last Level Cache Controller (LLCC) and DDR frequency
> by aggregating bandwidth requests of all CPU core with reference to the
> current OPP they are configured in by the hardware.
> 
> The effect is proper caches & DDR frequency scaling when CPU cores
> change frequency.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8750: add cpu OPP table with DDR and LLCC bandwidths
      commit: d3fca61fa36db3c085d7c6cce05c97245db23309

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
