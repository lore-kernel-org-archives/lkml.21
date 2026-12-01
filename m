Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156099;
	b=0szVYyUVGMcUSpv7k178o+g0yLXZhCP0sZ4zdYOZBM5YZ2HRa+w4Y1lhsbuEwXV5J0oX
	 JgwYgTPtF4sEZ8lkb5NsVgjSQ09kjeUY1WUj7330DL4JUC0FRH+6TjEcgRKlGeAt4t4Bo
	 NI6ZDFLVLzgXyJVhwIeTlv+/k1P8Ljhx1ckTvhz6u9zSP6+LyJyxbtb08B0qIqvnfOTmo
	 pNiBo2EtRKAK6vDz6d7N3Pfka4TuvzJYpg7dywKg9lg3TA2o2HjaY9i9NbJmAYy9E+rNM
	 XI2gl8zIvoQ9VX2gNYH7e/yhbU3UFXwpvrzNSAemLl24Gzeg+Y8ZCFuhMSUV1jenGIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156099;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=FEZmPrwh/wUBRUQOJ2p20CuRGPMJyP/sQdILvzKMOOQ=;
	b=AkV3bfUW2YStBIYnjJk0ipGZ2cRWMwpAhyA3a0qq61KB/aO+ZaXeP11yewOJdgiY7X6/
	 QfDjvFgEnKKYNGOU9mN0dXM6F9+wXlTvJs9BPbnioW2ZrdLC+v0T98NABLFSXv1z0SEDm
	 qlCKMK7fmBVFxfPApqYN5R311PWVmSD0u45qmX54u9sVUnR5YRl8i+4mjv7cJRYwVRX/2
	 i+jZEuMvlWWXBGy1fYCSXMyp5QcrruONOtS/yR1TPEPaivKHjVbhSFuFBAxpncMmH2E92
	 HEOXQIqj3pGSG/goK6Fr7o8BzdUiuPpjGpIgFPCDWpBGNNclrY7pV+feEYp4A7JFdXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9T5WRP0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A22606A32E;
	Tue,  1 Dec 2026 20:14:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T9T5WRP0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29A2A1F0092B;
	Tue,  1 Dec 2026 20:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796156098;
	bh=FEZmPrwh/wUBRUQOJ2p20CuRGPMJyP/sQdILvzKMOOQ=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T9T5WRP0NLEMuOM4Yy9qyRlMfpL3kcStPjdsBwuWGFplbKaLuCX3Br2YdmvOzAEB4
	 CMnDejBD+TFDq9TxbhXpFRIXNxeIIUS1ubLT4lhjOGs5udAaIwDxaCOfgcx9PwL1rx
	 HRQWMdxttB/z35+NsXxcNJY12Y3HVUFPlj0i2hex5oDkgHCLs1JQup5AAxPUWzmcVW
	 EHxqCnXW9+kVFRSpRyLIRz78HvtXHW6+BYKX1PPKEbXse3dUa9evk36XmybUF7d1DN
	 IcIDEpPQ9ADy8r2vtEDsAfYijcpTpd5YfPbq6rdW4xSgfOiU/gOLWLD1fE71mo59Ua
	 jlVE1enHAzDEA==
Date: Tue, 1 Dec 2026 14:14:56 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Nizat Mikayilli <nacht@dxdmail.cc>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	David Airlie <airlied@gmail.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Thomas Zimmermann <tzimmermann@suse.de>, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
	dri-devel@lists.freedesktop.org,
	Neil Armstrong <neil.armstrong@linaro.org>
Subject: Re: [PATCH v2 2/3] dt-bindings: display: panel: Document Anapass
 ANA38407 DDIC
Message-ID: <179615609623.3094786.17645420090538113886.robh@kernel.org>
References: <20261119-b4-ana38407-v2-0-bddc251bd43f@dxdmail.cc>
 <20261119-b4-ana38407-v2-2-bddc251bd43f@dxdmail.cc>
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
In-Reply-To: <20261119-b4-ana38407-v2-2-bddc251bd43f@dxdmail.cc>


On Thu, 19 Nov 2026 20:01:13 +0100, Nizat Mikayilli wrote:
> Document the Anapass ANA38407 DDIC and the Samsung AMSA10FA01 panel
> found in the Samsung Galaxy Tab S9 Wi-Fi.
> 
> Signed-off-by: Nizat Mikayilli <nacht@dxdmail.cc>
> ---
>  .../bindings/display/panel/anapass,ana38407.yaml   | 68 ++++++++++++++++++++++
>  MAINTAINERS                                        |  5 ++
>  2 files changed, 73 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

