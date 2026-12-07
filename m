Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796674412;
	b=b4cODwqLcZd5YuORNoRVf1WiA5JBTfsvbR0GaJj5rrBCS1TkwpZ46jdsOfL+V83ZYv5l
	 4rtU8j2zIPqg5kG0DBMTCL5jgjwaHMiMcw7PNqM3889hNBnYXTlZR1+m6D+Jk+ZHqRFUk
	 yqzO/fwJ/xbXzEbTEid8QnVmy3EzzVJL4rbCWoH8yS62ewmdqxQh0yj86sFNvc/xcfYvM
	 yUQpthpGejn4YNqZPX+4O5m6r70akcOyewDPMFT+LfkFK+UoRpRvx8BzjjXFdFwfDkh3E
	 p1TI3054ATukOx3zAa3hqtrdHjXG21hPWhqTWq+dW9YqJ8WeKe/NwWkrVMyc2hY906Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796674412;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=X9Mfc1DpvDEoknXEAj5TO3ZfI7UxQGEmduYUifktSdE=;
	b=hBY3OJBAZfdOqyQBehVTXyhx4Bx1eBQqDYq3pZllNr5p+aCHOHaMaLBdwk0kpmHx929t
	 tAsRNmB/qCBG5Uv2kCR7Nr6Q8q8pdQALl6Ojcj4sDZDL8WPlrduVBn6X9XpVKKJVngFZ0
	 PoFZ6rSHEm15asPiiQhkub5tn31oZ9Yz8OM7l+cH+9VXBCeKIAqqZmAc5CPoImCtl54bW
	 qaPQwExAXyLyq+hWoa3CCVkeZ/0gjDRwsth+pYth5nhdlOHxHdbSDkV8pQgJQFBEBs82T
	 vk5nTYrBWyBIsp3tMccFJOO5FONjx7eS7VMqXI95Iaio25M1bmiVL3I6F4c7zjdtKxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="F/37Dn+I";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4988E606A31C;
	Mon,  7 Dec 2026 20:13:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F/37Dn+I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9B9701F00936;
	Mon,  7 Dec 2026 20:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796674411;
	bh=X9Mfc1DpvDEoknXEAj5TO3ZfI7UxQGEmduYUifktSdE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=F/37Dn+IbaAlivdzHwqBOCB2xkMs2DUc7r5cq+3YbYaERJRlb5q25i8OJ6DMSo76f
	 FkM7m/fHw2DZC5V644+Oht0wvJJQZsBoJFkSZGebdfnU+Qlt9Mjl/fHhCWVj1A38tp
	 E1BH9vkuM34IuEt8szcsTTWbV8zm3X79D5TlVYW2iEQkPWlsmcAA4QE3KvaMtAupk2
	 hGWdD/20Vbo8NSZkTGkteS8DZ5JPy5yPtaZL9QQb48ktfiboVChOsjerHqZeiqRF4n
	 ayZeMq7GEgqW9j3MRgiTQr5up2ELE8fZoDqY7f5OFNnhQ2YhY6IMbwTRmd3UvqYvpi
	 rCkfXER5xhr2w==
Date: Mon, 7 Dec 2026 14:13:30 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Vladimir Bely <vlwwwwww@gmail.com>
Cc: Abel Vesa <abelvesa@kernel.org>, devicetree@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Stephan Gerhold <stephan.gerhold@linaro.org>,
	linux-kernel@vger.kernel.org,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>
Subject: Re: [PATCH 2/3] dt-bindings: arm: qcom: Document Samsung Galaxy A3
 (SM-A300F)
Message-ID: <179667440969.3026742.820548829295526027.robh@kernel.org>
References: <20261129001334.988276-1-vlwwwwww@gmail.com>
 <20261129001334.988276-3-vlwwwwww@gmail.com>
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
In-Reply-To: <20261129001334.988276-3-vlwwwwww@gmail.com>


On Sun, 29 Nov 2026 03:13:33 +0300, Vladimir Bely wrote:
> Document the compatible for Samsung Galaxy A3 (2015) LTE variant
> (SM-A300F, codename a3lte), which shares its hardware design with
> Samsung Galaxy A3U (SM-A300FU, samsung,a3u-eur) except for the modem
> firmware memory reservation size.
> 
> Signed-off-by: Vladimir Bely <vlwwwwww@gmail.com>
> ---
>  Documentation/devicetree/bindings/arm/qcom.yaml | 5 +++++
>  1 file changed, 5 insertions(+)
> 

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

