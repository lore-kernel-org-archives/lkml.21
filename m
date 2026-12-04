Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796427419;
	b=PkCnuSb9d15HqaDd5yjIyCXbSyP2hbZhTYTXVjQeHEXgglJqXbdhOqsvueie7jNOowtR
	 t4Tu7QJSaPWBLU4w9L5PWb85TPRKK/tu3Eo8H3iKf74osrvUQbZxsR5LhSPNkLdHyPwU/
	 Ry9y//fmORUXvzBRA1E9ai8rvxiKXXKBe0g3O9vboUOHym9PV6w0r0jR0/XuLr4ngJm93
	 YXxAEJj47KkTz5Zry4YFfm+Mbn7yI0oUrtQUwFG/ci0RAjC6GO8ZV9/MpH75jECQQP+cA
	 Tizwy7E8CrwUwweM4ZnPCbntU+XOp6eK09+FZSY3vNgsqSEIocNET2gPYq1X6rjiIcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796427419;
	h=Received:DKIM-Signature:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NI8k/VLMh774nFVQTpKX+uBu0EWoxoio1uCD+XuCmvI=;
	b=nqhKo7PqlPy0ofRG+crmYoLyqBef9HFeu7ld/8+QvVQJaLQgsjc7xBTmmUZgr5O895Fa
	 hepA+x5526EX7yDiNyrIA0VGjuzD6LAAcGQqeRZ+lm70rmOE2ZxjljOJ2cqYf/oUx683P
	 BM20dPZvPGyaga54ua5AvNilevptJlL3FfFhWZoQvZpzXc0TZLph4SfxwB2lHjYtwkjRp
	 w88cpFIIqe/v/l8onV/Sp6VwdPJwx/b6aZ0RZOjfHIcFrsTMZwWwvLQ6t7b0mb0CS3UQ3
	 0usfyPMpEbmxQIvslqg5N6+MnEw+t0tXvLozn+h3xvxa/56PuhxVE/tSJWaYXGoI7pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klCnP5Bv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B19606A696;
	Fri,  4 Dec 2026 23:36:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=klCnP5Bv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DFF111F00936;
	Fri,  4 Dec 2026 23:36:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796427419;
	bh=NI8k/VLMh774nFVQTpKX+uBu0EWoxoio1uCD+XuCmvI=;
	h=From:To:Subject:Date:In-Reply-To:References;
	b=klCnP5Bv6k6EtzhQOa/QogMn6tYItOogqhdc4yfSkBe3q6IHZa0AS4scUwM0uKwJa
	 UJ+j0nA2tIGIQ5PRCj+rnoJPjXp01ZWOLyN2sOB5AOA8uFBlNPeNIn5u0oHCuzs75J
	 jai/hiwnmX3N+ODXZJqQMN2N197IGhI2m/vtZoHr6UYbsj6pYS9SXkGOVX9ewQojJh
	 eUdJqIot5tLJq35itdJRFdC+H0wkNY8beLva4f2rDeUrLnUI8vaUqujggzMwcvvvd+
	 BZbkeuQd9mI2Lyxv4T6mYbvEyJme6uhJK0C4tflPLTFx7kqG3mIlKFiT32cUlRoQZw
	 zyGcQI3rDSpgw==
From: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	cros-qcom-dts-watchers@chromium.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: (subset) [PATCH 1/2] arm64: dts: qcom: Remove undocumented, unapproved aliases
Date: Fri,  4 Dec 2026 17:36:18 -0600
Message-ID: <179642739282.1649732.4307655114576975160.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261117133825.245191-3-krzysztof.kozlowski@oss.qualcomm.com>
References: <20261117133825.245191-3-krzysztof.kozlowski@oss.qualcomm.com>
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


On Tue, 17 Nov 2026 14:38:26 +0100, Krzysztof Kozlowski wrote:
> The usid, sdhc, display and ufshc aliases were never approved by
> Devicetree maintainers, because they were never documented as actual
> ABI.  There is no in-kernel user of these, although there might be
> U-Boot.  External DTS users cannot rely on undocumented ABI, thus these
> are pretty safe to drop.
> 
> No new custom aliases are allowed for years now.
> 
> [...]

Applied, thanks!

[1/2] arm64: dts: qcom: Remove undocumented, unapproved aliases
      commit: d6a0b5abfe2a71d04034eafdb08c6b506c9b22d1
[2/2] arm64: dts: qcom: Remove deprecated hsuart aliases
      commit: 224f767dc91ba98901eb010121fa2a4569a7a104

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
