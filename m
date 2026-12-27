Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798393155;
	b=t/Rw+UwvfOWB/qgZ6wE5docz5FmZ/sGgM4dZQ5cTGa++s154Jpf9qIvjjWsZe2tHtwoY
	 OY7ySE+jmuIblbHph31zKj5wbRtDLUYAjgHSX4QnhV651GhlbgsbsVzN2/PPJhz/sY1Sm
	 h4iSbNcO6gd+saZkoCyPN3rUL6Pte5nVV44ohTzQBnA2f9ZAMO92IcL5ZYZVYTGkgTrBW
	 xuSaKtk3mI5TpJXQ16l/71XAlHHAfys5hMefIcJ+qWDfdUCE4CrFwigJ79+/HCVAqEL+l
	 AJCYbNFolM6BO6EPvBv510HYPuy7Rj4hv3edDcAmXEaz6Sri/xezj7syz4XgZy2H3Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798393155;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
	b=hWm1ZXmlbaOECDSaTUbCfAIyemWm9lc/6KteE8v5MDCP5bbPcd2Vpx7z3+Ch6/2PFSRs
	 voJIFdpTuWzrPPDbc5El7s2NdYBfG32MAdIfixbHh3lZH7qI5rAnnN28YkpCbxLTJjldN
	 Ks8hbxlzIZNQ+P1liMFEWtkNrnxe3s1Mu2ZZBbAzqz2SwTYdE44KPfd/70L916eRsjHjB
	 2SSdkQu4f+1xyb/docvERPBSLR9D7bvsa+UNioAkOSWG5LZN5j8tOz+Q3HGHUTywbHVr2
	 CLmivUWqvd30FbfbeB9TEkD5Z1m9gmvcvfuWQuGzVIUFn1/tzQoUsBtlUsk3K/ZqBxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJhwHr7Z;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38162606A320
	for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 17:39:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38162606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZJhwHr7Z
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-56081eabcefso37779631cf.0
        for <linux-kernel@vger.kernel.org>; Sun, 27 Dec 2026 09:39:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798393154; x=1798997954; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=ZJhwHr7Zzj/n766iJYzIGxWi+PMoT2ZUJ7Gc+uEYs3psVuxr9ty25f2kQlqD8P+Ca0
         Y9nkY4zvPcK9oPT/8QqUfRQF/pN4aeLB0dWnUJb4J0zmmx61GfjPkQlcWX8hj+x3w63/
         WIVNOPrsGkd2bEifsyQ/ULYS4xE4uAOEXC8Oq7eFYQg5/Y0rKMEVxiqV+fXOHQMNs5Sn
         P+XjV/q0Lx8f1NOQbW9xcVGEYHK7C9+DHSFfuZ7n581ToSw26FJUeFmpa0AplLlDUZ+G
         Gzx9ESaGQD1MzmwqTHpEs3gj6zLSCctlnjUppNeuMyYxiR3rJt90HTd37Z1Ja0gNC7sc
         S0Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798393154; x=1798997954;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jP219PTXD/qXKIHuaCHgjv+iTw1Sx13ljmknB/9zAD0=;
        b=Caguti88xjH+4WBhKBtBJGAPKOc+V0tkIpJhoFQAjSucqUVtQtxveOta13jsJpnLKQ
         OxT1LOoGk1fALJLzVtt/mVc44LbSW5GtM416+o2WwOs3cl7jxzpznqOFOjDS8rRelxUH
         ZyNl9sflAvGt38X0/23FgzZXrIFJKmg5dwYhKcfuDBU5Fe39dlJDEOkYt3wliT5+7POA
         qWKRh50U2TPrygz4vVjtYrCfyEEfy4y+NcfepFNoLQikVp9y8WKkFdf3MfMg/JRYyo9T
         kBJtsX5HPwekolVOHMT5bcpfJHCEW5ylWh8iYqdMW/ifvB0nQsOiamRRpY7Ayc01Vpn5
         ffrQ==
X-Forwarded-Encrypted: i=1; AL+hErE6G3V9ttR45Blc4ge4dDyeVYLDNuFRKEGbw0o8SKcXpE/18m/ZMEi2Lu9IpJ9gj4MN36GT/an0rqHUE9k=@vger.kernel.org
X-Gm-Message-State: AB4q+uGy2z8b58ePLQOJd9E/LzdMBay7YYW2jXhdagS/kEbEYmZB/rcB
	yZ06GebhOcsLb05Pa2HxrBfNRQk0z8KRwQQzTpHve3WEyYB1ZmmePv2CnzM3zx4KUIA=
X-Gm-Gg: AZFdTZd4Eq6CP3RnpMu16TaMiJn7bcZBvmrs9rPP0XWA35YCBU+RzZ8xm1wsT+C2ViI
	6wRUXj087+1OtrdiHAWoJgDXeeGBn/ytKQO0Q5OzomLJYuRdO5YFbfaO29WJOPIWvHBslzmxqfD
	9d+JuGuG5JoIc6Z05P3Ul0NgY8QUJsfQeZKqA2W3PNn9MBQhC3QE9uYtgPNmhvt909HIJoIT5T7
	gbc8etVepUnRslJS7+G2vVJ96KBDulDiuFSBaIWbJM0Mk+P2jOy05Zqtn6wT7+iI/eUYfI4zMhP
	3RsU3CYt9CKwISwF/DcQMroW97Q+lyYytTb9/0RyhtKv1+3z/a5z8PQh6VbrTbupamS/+rPFpkJ
	UdD1WkZHX8+wsT/Gtf89kOs2rwlUJjJAhfet8ydrE0mfFK9Oh5Zs+DE5BgP6PzqKjUvuFRof/jw
	xI7dxuRn5M+ftBB1t4liMlrhilw/+YAjZQA77Ius3mWiM7duJFa+Gv0WELRCAclmKyRDEH68vZ3
	Xqk5LAgxsSZ8cYbfkWMws5ybdOMPoHRUlrZg4OW333GaU5y1XyE9LpfhYAz3aMU7GE5YARHX0aK
	mn2ua9C7E/EAXp9jIJzdAU1VElXAb55k+6KMib3peL0Ka+gQr3geq1BhGFP8mMGl1PB5YtF2lx5
	SpDeaE5g88NVVxtiXzt9Vqmrj+pnjBtmdlbL3hVxWcXF5nSxFfek=
X-Received: by 2002:a05:622a:3c7:b0:560:6fd1:f75d with SMTP id d75a77b69052e-5608f3d460fmr319619661cf.8.1798393154041;
        Sun, 27 Dec 2026 09:39:14 -0800 (PST)
Received: from localhost.localdomain ([2600:4040:203c:a500:1016:a66c:3ddd:3b5])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607be11020sm177494681cf.10.2026.12.27.09.39.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 27 Dec 2026 09:39:12 -0800 (PST)
From: Pengfei Zhang <zhangfeionline@gmail.com>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Rafael J . Wysocki" <rafael@kernel.org>,
	Danilo Krummrich <dakr@kernel.org>
Cc: sashiko-bot@kernel.org,
	Conor Dooley <conor+dt@kernel.org>,
	Johan Hovold <johan@kernel.org>,
	devicetree@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	zhangpengfei16@xiaomi.com
Subject: Re: [PATCH 1/2] sysfs: add private binary files
Date: Sun, 27 Dec 2026 12:39:10 -0500
Message-ID: <20261227173910.20703-1-zhangfeionline@gmail.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <sashiko-outbox-289622@kernel.org>
References: <20261227145312.71222-1-zhangfeionline@gmail.com> <20261227145312.71222-2-zhangfeionline@gmail.com> <sashiko-outbox-289622@kernel.org>
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Sun, Dec 27, 2026, sashiko-bot@kernel.org wrote:
> [Severity: Low]
> Will sharing a single static lock_class_key in sysfs_create_priv_bin_file()
> cause false lockdep warnings across unrelated callers?

Not with the one user that there is, but yes once there is a second
one. v2 will have the key in struct sysfs_priv_bin_ops, so that every
user has its own class:

	struct sysfs_priv_bin_ops {
		ssize_t (*read)(struct kobject *kobj, void *priv, char *buf,
				loff_t off, size_t count);
		struct lock_class_key key;
	};

> [Severity: Low]
> The @read kernel-doc says it is called like &bin_attribute.read "with the
> object in place of the attribute", which contradicts the signature.

Right, it is @priv that takes the place of the attribute, and there is
no file. Will be fixed in v2 as well.

Thanks,
Pengfei
