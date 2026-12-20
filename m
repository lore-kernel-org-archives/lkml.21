Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791654;
	b=knCpMaLkGQXhpRUsxYNMYBMNCNUdlOea5rL1ZKobEZsfykdqR56hueS417pI1HQv91WX
	 YLOi1lbXBoqtb0qlqT2q6hnhXu1qkdmBLdGbLgkgtU5po4tRKBIeC/x+vVSEaESDG1g9R
	 O/dYwi2hEoERdKtB8SaRQusWsP3tahZlHtAb63zk2zRzzXxDhGXrEyqxlDZWT/AnWQVs7
	 J/+PIi/GqArboG5pfltCkgrHFzyVtvbavCGmfeG0527vxUfcwQAXfgd/YTDIqIIDUQpnv
	 mecBfaSY3y17MLpGmK3CXB575/+B1dqMJ8bHYaREWGzDnqnitMKeygWVxrEykg8Q8rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791654;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9gsh532DSQbtN/Lr0JpVQ2Zxzrs0yUD8N3wnqwxirzw=;
	b=rPtWXHvfqrEe8F3c695uYnRhqcUa6uxcxy3yUp9bNx21wR6czJSE+9MAX8cYcbuq7qI6
	 gh9sBWN7bRSCqEfpuXbfrJUoOFF/V6jbiW48RZRrR5HIbzZVUE06lcg1YCvx8oielTjV1
	 67tEGVmQQHMgfgH57oDXgPMckEdkpuFzcaZhAMzbs6paePBajCASsqc5xGZ2gD+yUhN58
	 UCoqX1TYXP7BY/ariKHlpU9GGfmbJws1OGQUhL20GcEtjPid9AjFbzjHMMqEGCgTk3lYX
	 bLmWLgwE4kkU2DMStpZbOg553d21blyxktsDct3GY54kabLJjq9qRLlAnZ4tLavmCNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7eapbFg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B1D0606A31A;
	Sun, 20 Dec 2026 18:34:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j7eapbFg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5AD931F000D9;
	Sun, 20 Dec 2026 18:34:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797791653;
	bh=9gsh532DSQbtN/Lr0JpVQ2Zxzrs0yUD8N3wnqwxirzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=j7eapbFgt5yQMNMHBoetgG6+01pvgcDt4GYEj9Jp9/ws2phA/9N8UkR2ytdsFkrn2
	 Rw/Gt1PpDFPpV26lLGro+hRiFPu9+pL0rN1VqmM7jGNSzSFZtZp7493XcCVCqCGWFC
	 gEa0QOibuvUg9v2ZuKaIJfNznx5XaOG9jT3S5DsSmpeOZD8R7+yQSWjjfATYWzhNnF
	 FXSp6jxktYGqTW3EWYT3USyZJyz4Zu5kFFYb1nTl0N+0OOYJKG8u556hvyfYqkO6Tt
	 UeVvINekCfHpAOTtQkEbYxvl9gbaf9CML/iv/JQMpd+mpeO0vjXXmDm4FcxZPbM+Jk
	 ZCMg/2TtkjtNg==
Date: Sun, 20 Dec 2026 19:34:11 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Imran Shaik <imran.shaik@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Richard Cochran <richardcochran@gmail.com>, Andrew Lunn <andrew+netdev@lunn.ch>, 
	"David S. Miller" <davem@davemloft.net>, Jakub Kicinski <kuba@kernel.org>, 
	Paolo Abeni <pabeni@redhat.com>, Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Eric Dumazet <edumazet@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Ajit Pandey <ajit.pandey@oss.qualcomm.com>, 
	Taniya Das <taniya.das@oss.qualcomm.com>, Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>, 
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
	netdev@vger.kernel.org
Subject: Re: [PATCH v3 01/10] dt-bindings: ptp: Document the TSCSS on
 Qualcomm SA8775P and QCS8300 SoCs
Message-ID: <20261220-astonishing-ultramarine-ocelot-a9a44b@quoll>
References: <20261216-tscss-v3-0-28cc093b4321@oss.qualcomm.com>
 <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261216-tscss-v3-1-28cc093b4321@oss.qualcomm.com>

On Wed, Dec 16, 2026 at 05:55:36PM +0530, Imran Shaik wrote:
> Add Devicetree bindings for the Timestamp Counter Subsystem (TSCSS) found
> on Qualcomm SA8775P and QCS8300 SoCs.
> 
> TSCSS is a time synchronization subsystem composed of two main blocks:
> Timestamp Counter (TSC) and Event Timestamp Unit (ETU). The TSC block
> provides a continuously running counter used for timekeeping, while the
> ETU captures timestamps for external hardware event triggers.
> 
> Introduce qcom,tscss.yaml to hold the properties and constraints common
> to all Qualcomm TSCSS bindings, referenced from the per-SoC schemas via
> $ref, so that later SoC additions do not need to duplicate them.
> 
> Co-developed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Signed-off-by: Imran Shaik <imran.shaik@oss.qualcomm.com>
> ---
>  .../bindings/ptp/qcom,sa8775p-tscss.yaml           | 97 ++++++++++++++++++++++
>  .../devicetree/bindings/ptp/qcom,tscss.yaml        | 78 +++++++++++++++++
>  2 files changed, 175 insertions(+)
> 

Looks like feedback from Sashiko should be addressed.

Best regards,
Krzysztof

