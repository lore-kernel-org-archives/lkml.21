Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798187278;
	b=fDWC7Igi3K/mZLvBqeIUOzlhhPKq0BRRs4kYj5CmC9YHY1NiJrlUWUjRBxy1DA070aNH
	 rvYja8Z+hP2aoPKTJmb8pUWz+PGZ7dJqFSNhVzBt7Oy6zFbAtOYuURCW1CDAuNleKYLZQ
	 QEJmdX+Vh42HXq80BWblQTMklmxulxEsDx33EsRS0KLyYybiNrt8srw2k5JrwiAVgGUOz
	 D0b+tI6jzQVVjEGm5/76/dMclgn8whjBM72/cpgRkitNkb8I8XrwjWj408I29Grd6ueb9
	 8dV+XHCZC9ubUNwbGoHQNUovyrPyVYRD0DfxAB7g7znRSB/W6HpfK53lt8ScWLum3Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798187278;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=onTBW8yyASvaKns0DrSv7ZQWr8HH4QM1tlraOWdABFU=;
	b=KX74enwK9Pshaiu4XEwM3N0FHqXsqxqAxoUnzwsafT3SIg90IB1bbFLEIPBH/j1rtu0c
	 lVfDuF/6IVM9bLkJguWDPyg8oR4ODHTzEBaWNPvJ+cKRAOwvP59LGwcmoJA76LRTN8M0d
	 AI4xTYYTZcQV2btFNch5E64If61QiMQLF81/EMef+OZPzvgslLkG8WNy7BmmhjQJltiwX
	 IYlgqO8jV1NMfjHAcKYLvoee/N/AnLyzVFvs+RhXozLNCakJQ4CmYrIaJBrlwH9dBhl6w
	 XfRmd7W8G0HP9xWG+nFqx498sq3bx42QouX6laczIHKGOKNuJIMEpFHn8aYTdDRcH7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oue2YYYr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F49E606A31A;
	Fri, 25 Dec 2026 08:27:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oue2YYYr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663101F000D9;
	Fri, 25 Dec 2026 08:27:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798187278;
	bh=onTBW8yyASvaKns0DrSv7ZQWr8HH4QM1tlraOWdABFU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oue2YYYrdoJG0q+eqNMmwHXhXBUvXK4MoNDbUru5JugvW35GheuClqoirLYwd9Kvm
	 w0syXsh02WaO+XuR6O1N2deX371BegSg80a25ioS5tFbH+LslnU6+a8e6mb5T9NtcT
	 QqotxtlYwfXV/tsK0wEXt/eruFcCjx/PAV+yTcvds9g8lSIcuf4RYJKSoFE6tT8eMC
	 gk7jR9YV926CjSJswoomk2vneEY+QJjxUQziH4CNRuJHiOhSMkPc3XiFjx8iVHY05+
	 70BkHdJd9tS8sDEWp9pz4fihSYKJCktg96YS3NV4Xc8bH3QBv7dGVd9h7NB4b8bvhT
	 XNjQtZ2wGTlZw==
Date: Fri, 25 Dec 2026 09:27:55 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Adam Szyma <adamszyma@wp.pl>
Cc: andersson@kernel.org, konradybcio@kernel.org, 
	konrad.dybcio@oss.qualcomm.com, val@packett.cool, robh@kernel.org, krzk+dt@kernel.org, 
	conor+dt@kernel.org, linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] dt-bindings: arm: qcom: Add Dell Inspiron 14 Plus
 5441
Message-ID: <20261225-cordial-amorphous-gibbon-4d4adf@quoll>
References: <20261224134354.37472-1-adamszyma@wp.pl>
 <20261224134354.37472-2-adamszyma@wp.pl>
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
In-Reply-To: <20261224134354.37472-2-adamszyma@wp.pl>

On Thu, Dec 24, 2026 at 02:43:53PM +0100, Adam Szyma wrote:
> Document the Dell Inspiron 14 Plus 5441, a laptop based on the
> X1P64100 SoC.
> 
> Assisted-by: Claude:claude-sonnet-5-6

Drop

Please run scripts/checkpatch.pl on the patches and fix reported
warnings. After that, run also 'scripts/checkpatch.pl --strict' on the
patches and (probably) fix more warnings. Some warnings can be ignored,
especially from --strict run, but the code here looks like it needs a
fix. Feel free to get in touch if the warning is not clear.

Best regards,
Krzysztof

