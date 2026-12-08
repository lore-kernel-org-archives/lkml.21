Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745984;
	b=UZKyXPFn38l5dzvJJ8xuWpvR3YZFz+q3DXUTkX6GHdnj1McGywUNkoHOUM0Pfrdfyh58
	 Nil2HkbTa75xR2XDLL6PHxdRjsQQ/3dB/XUf5a1NinsyBfTppXdbJXM6DHvOAc4IwYAoi
	 wPyjNDr5o1BNG54BsOO73AZjrMvE/US0blf/wolL0gGNqOjxOZgpmEmD5Pb4YdGbh67Fw
	 bQlM8z5Gv58+pym+YcpY2IuSDQu2g1Mp1YLsfgB24x1UacV5ssDFfY/a3HSnKr4oYAFc8
	 Z8lijCN+2jD0l/LDfp2GnkeHxiWfi/7t23RHidjlbuZ7ACqB+fAe/rj/oFvOUL4nzMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745984;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Pqncd7F0qh9AB3oDEoA09FqvU71ioMrbmIciQe1FrjY=;
	b=S7Z5nylIz5cqpEjV25vyWV2Gq+lO230vorQ5KZstBo9D1Kg1DnLac0y9Q0YmLs9KWlsx
	 J3AVscih/p+19QvrhqDdKpaoCqWR4CTiVpRkevz20+3V3v4R4VxxsXP6mLQ06dEmhKm8w
	 bmWdPvggjveU0St2LLPYEEMuKKUSOeV5RCyU9i/O224KRayqbblMkrq22uddlHcgr8YfW
	 KRJxtxbWx0zSxOsfKsX+0hYQICXh0I9iUC+oNNPHmAPUqD6p4qJf28wK5dihCQP7kHpPA
	 2F1JhPdAUI+fJMZyY+gObHzm/kUYb6DG0s8iJzqVSOCHa709iw7rzZEzeV4rUBhJtvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMQ+irVp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11829606A31D;
	Tue,  8 Dec 2026 16:06:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QMQ+irVp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9FEF31F0092B;
	Tue,  8 Dec 2026 16:06:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745983;
	bh=Pqncd7F0qh9AB3oDEoA09FqvU71ioMrbmIciQe1FrjY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=QMQ+irVpdQO/ygFumaDypBxi7c24WHmuh7PbRSTH3/8DaUvx28tNy5EAerbsTJWGX
	 WPxi0yKu5NoyUp3xTsQkZY0149nSLWqRp19iE0coidILT3xo0UPqajcvo+lDFWPMzF
	 0w+hUbpxlUdKNq0JXT+XfQQH1mv92pyRXmHxRkFWK1rvdxsB66Vf7EADUtZIbZwanv
	 ounmO1ZbInOV7RDcTQVu/1PeZxOwcGiKb8z67cGc97ebuBHmqIgvpB7v8yw7h99TVh
	 4SNX9OSAi1sBlv4YnRnr/saFy+4pA9ABSSUgKEBZXNIf2ArTNznQaXl+D75sPjwTIM
	 8qpi6Li7hhy2g==
Date: Tue, 8 Dec 2026 10:06:22 -0600
From: "Rob Herring (Arm)" <robh@kernel.org>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Srinivas Kandagatla <srini@kernel.org>,
	Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
	Conor Dooley <conor+dt@kernel.org>, dri-devel@lists.freedesktop.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2
 labels
Message-ID: <179674598163.434673.12852499156610406274.robh@kernel.org>
References: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>


On Tue, 01 Dec 2026 17:02:19 +0800, Shawn Guo wrote:
> Nord has three ADSP instances. Add labels for adsp1 and adsp2.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
>  Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
>  1 file changed, 2 insertions(+)
> 

Applied, thanks!

