Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810871;
	b=mGyU4/9Dqmi6U+1ghPiqgD8uORX4QDfjkMsjiwHmGv6Xu92ICMidMKRWiiB0CS/x+dvL
	 GgcrkLSQGinEu5AbPtblRINI+We1oew9odSZDZUvsDiThrOvM9yGVPq6DkX3C/lrIj7K0
	 YCDujdKgq4zGgx89Z7lDqJTBfqgiFWuDhmQVlAwsVW32aVu/5xqyR0Trq3bpmV7Plt2fn
	 Y4qLQkL6+aN67UpQ3I8uZQtfjJTsZWpuZo2goNk4te6JvqFkP2lVy+weU8hhuuJ/jSn4A
	 TGfAUL9AqJiL6BFhAtNC5ylmCXqRpZMJlCyI7ZJPqnpqxtUoxO3mfURcpzDIytIXYsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810871;
	h=Received:DKIM-Signature:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer;
	bh=1uJDGSuqk284jQOGsYnhsWxeM7zApyMCrws8spleYFg=;
	b=JoUB6tMQH5KOMRFKBeU44OJCtGzvErea8PE4zaX0JJolGcjs/tXUiDuojHRFKCKK8Qm1
	 owaQE65gRtyyZnRpkJhS+FTU2GnbZN8fYKLOR+64NgSgxjU2gbJj8l61PW4YI1CuVcbu+
	 6QAn2Am5YoIk2mX0o+Uy9XZhRkRchl9XoLFRzL121goFojUqM2mxCAXJUZKS4IOhdir2p
	 WeZlJiUIhk02b2rVIme2z+lqKt3xQUTFvENzKlRV934Pi2kOZpZTfN3l7hIsAE1/ooyii
	 eaouZYijL2LLPNbIMH+1Wr7VPpXEsz3MpQ7dH5P0ibDxGdx/fwgKE4uowSalUsqChiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4PBpiYJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67D8B606A32D;
	Wed,  9 Dec 2026 10:07:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D4PBpiYJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F5441F00A17;
	Wed,  9 Dec 2026 10:07:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796810871;
	bh=1uJDGSuqk284jQOGsYnhsWxeM7zApyMCrws8spleYFg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date;
	b=D4PBpiYJear0mtDvsUN27Oqy3uatioEvpLHAydX+Bb3YuP3P6OzAXqEu+6izihSdN
	 q7GZO/JiVeMzX5iMKnbnzEOcx+RKLmTa7g12huDomVZ4k71HMG4UUY6vE9S/sQAykV
	 2Okl7jvclQdHgqO2kY47tVC4Ajl10a7ptw/cApsmESA0wWktgjq/AJF8zhuZQmfRph
	 LG/6hc9bDrm+FYESYKML99L7zcxLBhLZSjDMZYWJ2H9N9uSnYbFMaxzlX3J0xqyqEb
	 CRlOMbv4Uvtt0CoJYCL4z/lqCuJIK9Wo3xfOJ6wQeCf8wHwfA5m3a0z4HVOO2o4z63
	 XwIinAnO/Hwdg==
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Yong Wu <yong.wu@mediatek.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Roman Vivchar <rva333@protonmail.com>
Cc: linux-mediatek@lists.infradead.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org
In-Reply-To: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
References: <20261202-6797-smi-v1-0-993ac3c36b8e@protonmail.com>
Subject: Re: [PATCH 0/3] memory: mtk-smi: mt6797 support
Message-Id: <179681086556.84286.1548718973832556430.b4-ty@b4>
Date: Wed, 09 Dec 2026 11:07:45 +0100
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
X-Mailer: b4 0.17-dev


On Wed, 02 Dec 2026 20:11:45 +0200, Roman Vivchar wrote:
> memory: mtk-smi: mt6797 support
> 
> This series adds mt6797 SMI common and SMI LARB support. SMI common
> requires both dt-bindings and driver changes, while SMI LARB only needs
> a dt-bindings update as it falls back to mt8167.
> 
> The support was tested on Xiaomi Redmi Note 4 (MTK) with out-of-tree
> DRM support.
> 
> [...]

Applied, thanks!

[1/3] dt-bindings: memory-controllers: mediatek,smi-larb: add mt6797
      https://git.kernel.org/krzk/linux-mem-ctrl/c/cc9d91d6b9b6eef1de95aa5f00c812cbeff264f2
[2/3] dt-bindings: memory-controllers: mediatek,smi-common: add mt6797
      https://git.kernel.org/krzk/linux-mem-ctrl/c/e96d5af0f552dd9296e697e444e62cd6e881775c
[3/3] memory: mtk-smi: add mt6797 SMI common support
      https://git.kernel.org/krzk/linux-mem-ctrl/c/72665ab574a7c5904f44e4744b217600bffb13c2

Best regards,
-- 
Krzysztof Kozlowski <krzk@kernel.org>

