Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268684;
	b=GXCNgxHBpJ0kIsO+zCXThCGV5S+STeuEa1wT+/gXleUYqASbDOf40iG2kHtlpcSrPhgx
	 a/M+fOkhxkJf6/4pZf/sx/eMz+5vhzx/d+Ob+0NefIDDOG8F3Y++ZAFC1wF+nxWI/KRAN
	 n+wfteS8ndXr6Cq7gWm4b+RU7Ps6Yu4mqloi77x5lswZNfs83sqfeaGgFoLOC53dHBZEm
	 fMfBxSrGdJPztFQp7mUi9SIe5HJfmiekQRrYLdVIpExxqtEveBIrARwZZdlmDt3IkPQG1
	 e1Mjlis7N1shcNwGYjT0MDwVjTGy8MAtJ5VunnUCAe1OahMIr4Y5ZxHGbS3UTZWuxtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268684;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=EUK60cyBks4Za1tpFF9bcUDGH5kFFOUp0tziH8KfL6U=;
	b=QKaBp5HNCYxncp4Ikb9+JRwsdBioLxI+84EMKi8j8HRd5j8VVha/lXhyVW7P6vNyoDTp
	 C3iG4BhRct8GXuytkXquc+mGPgLVED1zZ4YEqrC6hFP2uInruBnqeFjBnYvYg2uwQCApn
	 cKl00oJPzB/Dg5RBwa9bd0xQ2tUw5194xWCil6+2RW33Gnoo7zR94WwOlw+OpxAWWZngt
	 lFc0DZDoZRJtI6R5o/B6H73bo0zpCYvRM2FoYXsHIcngwIHOBnVIYFrr+5szUWeWVH3YR
	 WmnXIcsJUz7c8LyFAVULV3/k1RJFuKo3pESFxkIMIL5kZvoZGfq/ifOjlNv3rP5H4YQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFWa8Wv5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A73C1606A31D
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 17:18:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dFWa8Wv5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 30FA51F01564;
	Mon, 14 Dec 2026 17:18:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797268684;
	bh=EUK60cyBks4Za1tpFF9bcUDGH5kFFOUp0tziH8KfL6U=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=dFWa8Wv5G99plYBprI3K8jYya+68N9Pr/a0g5ahHxLgSnF/jAHOdG4IZ9ISGWxhkx
	 2BGlOIWfpAHN1rICdA0o2Y5OuZeQ5u4j6RJQBfpSPjnX4XQmET9/1l2+rQcEl1KHsz
	 dzCVq1YHafkfsuRZrEgpKQZk9THv5rmzT+25lTOfJqMg+8/b4UYK4kyHClm7cMw+3Y
	 zx/v0HSOlXRV9lvNayK38cN00jWT0ExicNGMneYUjokRnCUtT3GDtHGdFt2ywXg23f
	 2jCtMS1l32q/zEyqr7zy9vFpI5uiIfTuCPUAKh+TvXIM1h2IJ1I3wQM1ynwDeAzCRo
	 5Q55TlpU2Vwyw==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v5] ASoC: qcom: q6apm: drop the unused SPF state query
 from probe
From: Mark Brown <broonie@kernel.org>
To: Yong Zhang <zy349931@163.com>
Cc: broonie@kernel.org, srini@kernel.org, andersson@kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com>
References: <20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com>
Date: Mon, 14 Dec 2026 17:18:00 +0000
Message-Id: <179726868063.34690.13261155075089122155.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1102; i=broonie@kernel.org;
 h=from:subject:message-id; bh=YDoVcZ3gL1Y9pa2f/PLZpBAL3lKeHbNBJnsNivfiPzM=;
 b=owGbwMvMwCWm/754w+YLFp2Mp9WSGLIVVE5Ov7Bh1ldBk+wrG8p/8ZnnVYY0r2e1062c98Ssf
 qp8xpyTHaUsDGJcDLJiiixxWdwv60ter+E7uLANZg4rE8gQBi5OAZjIonyGP/x+9n+3m9cdyCwx
 +jfh5KlHJp7Td5dLZ1a36AXnt65OCGf4p7wi3Ff+7X/1esnkwL6zJwrir0rqnF21QuBYfuuh+xI
 M/AA=
X-Developer-Key: i=broonie@kernel.org; a=openpgp;
 fpr=3F2568AAC26998F9E813A1C5C3F436CA30F5D8EB

> apm_probe() sends APM_CMD_GET_SPF_STATE and ignores the result.  The
> query is also the DSP readiness check in q6apm_is_adsp_ready(), which is
> called from prm_probe() and always queries the DSP fresh, so the probe
> call only adds a five second wait while the DSP is still booting and
> delays the child services that are probed after q6apm.

> Drop the unused query.  The readiness check keeps its own query and,
> with the APR service callback installed during probe, receives the reply
> instead of timing out.

> Tested on the Xiaomi Pad 6S Pro (sm8550): the boot no longer waits for
> the timeout and the sound card still comes up.

> @@ -906,7 +906,6 @@ static int apm_probe(gpr_device_t *gdev)
>  	dev_set_drvdata(dev, apm);
>  	g_apm = apm;
>  
> -	q6apm_get_apm_state(apm);
>  
>  	ret = snd_soc_register_component(dev, &q6apm_audio_component, NULL, 0);
>  	if (ret < 0) {

Is this true for all boards - there's a sashiko thing suggesting no:

 https://sashiko.dev/#/message/20261214-q6apm-silent-v5-1-2cadb06d5ec3@163.com

-- 
Mark Brown <broonie@kernel.org>
