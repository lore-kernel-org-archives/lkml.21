Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796153073;
	b=2bkRfjNKOGqA6iGcTxWCDw9C01s6q/Zrk2tKSk18Og45gGMR3+RwoL2/qJlYdbLHzFm9
	 xuBUW+oAVEgLX1O7yverzI26t8Bw1lcPdHc0Iq8NTPW0TotVZPrKWQ0H3eKbkpDNDKlM9
	 6pYr4AMp+8gpN/5KDDfrdPpexX6Aenv2H6PrDynMy2/S84OTmB8fJX2i4f43Kkg3FqI5p
	 szCWusEl4gCSeFELieEpDGr7IGKLRMxcKxB9xPvN6e41Nar4exmdzjMt3B9ENcZfYIChV
	 aupCDqIobxSPntTWaTTagajBJa1mQtNMitWVILoNsdE6M7rcH6NihPwhpvTqdzJGlNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796153073;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=oJ+KLyh3jEtoe1J1MrVFlQgurBaqizqyqJ9C1GIXxZI=;
	b=nS1OFMFdx67yd3Z5NimRl98GsTeEbgsX4WWFriN9Ygf7zYEqK/CJyVp5jSad6Wbn2c0F
	 TVe7zvv01nMi4B6FgFYYV0uzs3CGKSCM77aPK7hi0qiF5lu5fwnGsF2JMVYFjjZnnXLoh
	 ysUHjsS7lhBmDldKQCWjSSSTyKPh49Pl7dQE3FmOmL7D4L4Nh6zkqulWHwnugmq+4OvML
	 xG/ddVGirkjDr3tXgtnxmdIEMdbLDjZJghZO3T6pEpDxa5zQJTVUzICA7GBVzmyDVt2fP
	 4OAzxE8XH4KSTgDHez6W7Q29Yk0UGmO9zk1FhGvDr1kUzK6zfT0e8wDl+zy02PS1n1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXwjhVWL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA5DE606A31A;
	Tue,  1 Dec 2026 19:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SXwjhVWL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 303281F008A0;
	Tue,  1 Dec 2026 19:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796153073;
	bh=oJ+KLyh3jEtoe1J1MrVFlQgurBaqizqyqJ9C1GIXxZI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=SXwjhVWLd+qaPe2XDYoRT9/tPN2lo055JL2GjoDmGhhbXOuCxKQFzoI9a7w4/o/S3
	 28SZa8hIXpllZ8a/C3etIfK6qPsKNJNU7O3y+Qa3r7D8Jw5xtu6NqSdj38iP//XS7Q
	 zBACZ8OWMmUs5IATOzQM5BKHWyS6FszuteuOn1VxxVzAboOKMo1AOt7V2A82E6+aOv
	 7CzAmqc4e2drKsR1lbXKdyS7ap49ImwF5hTXWPtupxFneX02H+F0NBa66Za7a9qlI5
	 XJO93U2C2LZ0dRksgEywZMGYJBtR252qD1URO5jHsOgnB+vrt0y6eiZMaVmPYFPgtF
	 92rvndn+FoMJA==
Date: Tue, 1 Dec 2026 13:24:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
Cc: David Airlie <airlied@gmail.com>,
	Akhil P Oommen <akhilpo@oss.qualcomm.com>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Jessica Zhang <jesszhan0024@gmail.com>, devicetree@vger.kernel.org,
	Simona Vetter <simona@ffwll.ch>, freedreno@lists.freedesktop.org,
	Sean Paul <sean@poorly.run>, Bjorn Andersson <andersson@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 3/6] dt-bindings: display/msm: gpu: Document the CX SMMU
 aperture region
Message-ID: <179615306949.2983111.9123834762934555522.robh@kernel.org>
References: <20261118-adreno-scm-fallback-v1-0-e99cdbf3121d@oss.qualcomm.com>
 <20261118-adreno-scm-fallback-v1-3-e99cdbf3121d@oss.qualcomm.com>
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
In-Reply-To: <20261118-adreno-scm-fallback-v1-3-e99cdbf3121d@oss.qualcomm.com>


On Wed, 18 Nov 2026 18:38:27 +0530, Puranam V G Tejaswi wrote:
> The CX SMMU aperture is a register block in the GPU. It holds the
> location of the GPU SMMU context banks that the CP uses for pagetable
> switching.
> 
> On some GPUs the block lies outside the existing GPU register regions.
> Add it as an optional aperture region, so the driver can program it on
> platforms where the secure world does not.
> 
> Signed-off-by: Puranam V G Tejaswi <puranam.tejaswi@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/display/msm/gpu.yaml | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 

Acked-by: Rob Herring (Arm) <robh@kernel.org>

