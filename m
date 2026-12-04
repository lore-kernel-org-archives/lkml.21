Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796420439;
	b=JCrOoUy+Q/TzyeIJwlT5iwPKq92JdrNktdsIuYtKAbcL9qe02eB5wRgqEgay0rcoEZeV
	 OcMMdixKlWYHx3BQbwnWh0hSCeBgnTJRFJgOePQldxSzIWdmvWohaqhe4tZopFJ+mseYO
	 ZrWFkBRDhGD4Sla1gP1Ma5DShV/NDdoS9IE12u+2WodcFwXFnU4TYEBylj0Es5E3cojDA
	 3295p6GyG8pXzyO8BJRfTkFXJCDTRVa6xyNlgZWN6AXYKC6CS84S/345rsUVAML06Osz2
	 2NUVVZD/RBd0o3eMKb6vB6LaXIMLZNkybT/PjVy3EgwXlHCiAnWjX6kFu1yf6kzHbkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796420439;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=tuL7LyxfCSNsC0hYqSjv1Wo1YuS8QLIyCwmJdMrQZUg=;
	b=N5vYH+l4KQK9w3Vc9rQNs2Of1hQG3EXXNIY9U5HtQzvtl7Gn4fUzVyWDU2LdxQfNUR5l
	 jxmU4W1oKbsMfpHK2MxarDf4Sfn0WwxtmEhA0Q0d1uzhXQ9d9eQQ/Z0vXU3MXYUZWO1yG
	 kF4NMurYLFdv8jpk7nOMmJ5l9hMEMHDyK6+etjQYgotENArD6ddhJipxXdbGmS32DzdoK
	 rcvYqayjhsmYTJijLf3qW5TazHL51VaRFN2v8W9o6MvHbsQjuOAPQSiiBZtmLm/87xuHq
	 RyV3WWjmFC8dw1ja/hjxQC4wuv/9kc/rrMIJh2B8s4Av9VHAiDUwizyLElvJWEUuqZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="hkQV/Fv5";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9531606A6B6;
	Fri,  4 Dec 2026 21:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hkQV/Fv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 94C6C1F00A13;
	Fri,  4 Dec 2026 21:40:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796420439;
	bh=tuL7LyxfCSNsC0hYqSjv1Wo1YuS8QLIyCwmJdMrQZUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hkQV/Fv51Cl/GrT+KejJXCVAN2Z4TtAbEAG11qxkurnQ9EcrLWA61hG6IMRdlCu5O
	 eXq3JlCSeSes4oF8iJIvuq2Ws6c7A65Cly5inLacuVoO4KA0M2xhvaLsBbOIMG+hbj
	 6caXIqXinpBdIcTDWJB6xSCXIAtn6bY1SUUOjGU+92uqbddfb8WKrE8/hk6IdJvrtK
	 QnkW8BPtE22lwhOlwlnEUuv9vT/k12vy09deVI8vLvPIu8MMYtv6sVvhV7c2Q6Imfh
	 3l4kN0CRPe7zSlmkmYg43KYhEtwgQHEQzCL3xXKzorL5cJfzqXT4p80gbred8lyOS5
	 yTGEn3DTIlauA==
From: Bjorn Andersson <andersson@kernel.org>
To: konradybcio@kernel.org,
	Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
Cc: robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-arm-msm@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3] arm64: dts: qcom: sm8750: mark the ADSP fastrpc node as non-secure domain
Date: Fri,  4 Dec 2026 15:40:00 -0600
Message-ID: <179642032017.1328189.13012174420911559086.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261111035731.940893-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261111035731.940893-1-xiaqinghuan@mail.ustc.edu.cn>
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


On Wed, 11 Nov 2026 11:57:31 +0800, Qianhui Xu wrote:
> On SM8750 the ADSP fastrpc instance used by the sensor core (and by the
> other non-secure ADSP users) is the one the firmware exposes as
> non-secure; the CDSP fastrpc node already carries
> "qcom,non-secure-domain", the ADSP one does not.  With the fastrpc driver
> keying the secure/non-secure split off that property, the ADSP only
> instantiates /dev/fastrpc-adsp-secure and userspace never gets
> /dev/fastrpc-adsp, so libssc/hexagonrpcd cannot attach to the sensor PD
> (qrtr service 400) and iio-sensor-proxy reports no sensors at all.
> 
> [...]

Applied, thanks!

[1/1] arm64: dts: qcom: sm8750: mark the ADSP fastrpc node as non-secure domain
      commit: 6b032524be16fd2c869f767e1f52c847fec3278f

Best regards,
-- 
Bjorn Andersson <andersson@kernel.org>
