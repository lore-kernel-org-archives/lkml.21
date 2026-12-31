Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798713253;
	b=kjvSJB7tGATI7qlJJKW0fac6GzwW3jzJHRoUljsXjeZ9N2XA2IkcczFPf6JMN1ywTxHv
	 bk1W7IdPqIE0AtMvCZs6acaLKyRZPpQ4bX9hgLl7Zr5fAgNF1Q3kPJt7FpJxCIxy9Txkp
	 cbwCJrpdkfk9vottMB7FyE8CY5s8ZvKB8yZiiy98wjydxxX+JqzDkdhBVw5I8sMH0Tgj7
	 Ow5potqJnNCFtqAVHYggaViSZWXRZyBqtpYahGS7bg1UTgk7jrOjrTruA/XJYR6CuTxne
	 8bcLZVhd/0a8lnRQFJ3hlh5hsTi7o81d1Q6ahuCAKfPZ7o1WsRv7OMNmhxLh0jjTHTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798713253;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yAQkE96J7VUbGSW75j3Wj5YDLyqfNbn14fQ9q6eAZpA=;
	b=nsnE0Y/XA9Op5W9JeceTjxzo9LtCpd5dUhOdYPDrt5EytQlGN8TBGK5HiE9iX5Mj9un7
	 IArSujkBt+m4PvNO6RAZiEcld2Gk+cX8zW6HHnWnCI7/rhmXUETIQVsMs2GtJwAg9aED8
	 A9Z9gNV1QJOnzhHqMtvovWfF14/Vs4kkn8pc21cMsc7u/WICdZdrVFidveWUXMV58adEF
	 JHHMZcy+X5TpZDr/j3dwwkW501V5V+GWDGSzdHjfCpsh0bPLxOkaobKjtT5fUdBfFwjLT
	 eNiBX/GV0PGocyGP7uVKRknRpJogI9dtcQ1trNJixNVnzrUo/HLGl2En2HVXQISuLDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhPcbR5D;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1EAD606A31F;
	Thu, 31 Dec 2026 10:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BhPcbR5D
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7BFBE1F000DA;
	Thu, 31 Dec 2026 10:34:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798713252;
	bh=yAQkE96J7VUbGSW75j3Wj5YDLyqfNbn14fQ9q6eAZpA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BhPcbR5D67lk3VStvMJB0Pb3i0JftLA6waR4LBtXKXZGnD/e5Cxi3X+0UiAXaMqHO
	 qy6Mgz5MHb5fflf6ja3r9j98wJacqizozWoipmPFEuDTs3NhAeubjOyS5b2re7+uHN
	 CeglH2js9PSE1exLLXrexy4G4cD/bOUD7erfDHnaC8E2rwuqBInsT8geKA8zEoRN3c
	 F+2hNbwam/8R90Hvp8WmJlUFPJX3B+AhrOOU4C0Cxmx+cTJ/PK/1y6xyIkqbhIsPPl
	 PTkUg2ZhTMFgNiKiPtYeQZGYXo9wz9biDdoHOEHLjfADFLmTzVBhxLizit2Jt7Ic8w
	 IK05+CXbPADAg==
Date: Thu, 31 Dec 2026 11:34:08 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Ram Sargar <ram.sargar@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, Bjorn Andersson <andersson@kernel.org>, 
	linux-arm-msm@vger.kernel.org, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, 
	Manivannan Sadhasivam <mani@kernel.org>, Jassi Brar <jassisinghbrar@gmail.com>, 
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, Ricardo Salveti <ricardo.salveti@oss.qualcomm.com>, 
	Komal Bajaj <komal.bajaj@oss.qualcomm.com>, mfd@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/8] arm64: dts: qcom: lemans: Extend TCSR register range
Message-ID: <20261231-peridot-butterfly-of-advance-f317e2@quoll>
References: <20261230165239.3626774-1-ram.sargar@oss.qualcomm.com>
 <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>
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
In-Reply-To: <20261230165239.3626774-5-ram.sargar@oss.qualcomm.com>

On Wed, Dec 30, 2026 at 10:22:35PM +0530, Ram Sargar wrote:
> The TCSR hardware on lemans includes request and response

lemans or Lemans? SoC? Please write consistent text.

> registers used for milestone communication between the HLOS
> and other subsystems.
> 
> Extend the existing TCSR syscon register range from 0x30000
> to 0x40000 bytes to cover these additional registers.

Additional or simply missing? Then fixes tag....
> 
> Signed-off-by: Ram Sargar <ram.sargar@oss.qualcomm.com>

Best regards,
Krzysztof

