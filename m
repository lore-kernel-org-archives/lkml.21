Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=206.189.79.184
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797837384;
	b=WPbJINrswEexgS7pkmXadKOI6pw3WsXIm5iGAzYlVR3BDgLPEkOZtEX0gW0B791GNybs
	 5hRWw0V4pyXTfVPeT7aHR1PBBCM8fYfkSoRXocHKI8pi8jX9YvM0WQ4/z3BeWDYeb2NxV
	 BgyT7QrGH2HF47ikcC28+7o80yMfqsd8Yvr9uADmfkDsorr+paVXtuakhzHbECxkRwGh6
	 liWyagxu8x0tpPRFl2lbx8uqiZMHeOPWNckzqJLWxFOKJMDS5G3ygdwG9Dy88zywLhA68
	 nanBHV44sLTOvBZgnSaGouiGuBdlGWy8STBEkRm9NSxmQKAACMATX4OnBU9kL2FldZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797837384;
	h=DMARC-Filter:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=HN9U6DNaqHyZvjCXzfizNAae/GezbYiScgNkPdqE7Ws=;
	b=qFTLJx57Ywtqjk/LRiNM8xdnQd7lmdAw0+fx5tQq56Q8yU+m6Wix9kGGa8X4gyHcy3I+
	 QdW+wJLx1K7v6faor7ac9MnQHFuclQOW9vaxtgH0q2FHV1E+E8d98QkjNTYpcTnKXmQ7o
	 MrYzFUf1bL77Q+F4FYybI3uFWLVusrhPY9iejU0JPeDNhL8fGMek0RUndUbvGYkaVtKd/
	 YoFd4zQOOVk+OThOUdYPgI8efeFllHHX2aq24IXCfIIoY4i6rZc9XIq6nmmUzkEtsyIWo
	 qh0o+JkOk2y7uvh6C15J1VPksWp9y6Htg37XJpgRqKxeQ9bofAfhYiD/FIpKn7SMHnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=hust.edu.cn;
	spf=pass smtp.mailfrom=hust.edu.cn;
	arc=none smtp.remote-ip=206.189.79.184
Received: from zg8tmja2lje4os43os4xodqa.icoremail.net (zg8tmja2lje4os43os4xodqa.icoremail.net [206.189.79.184])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2AF09606A31A;
	Mon, 21 Dec 2026 07:16:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF09606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=hust.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=hust.edu.cn
Received: from hust.edu.cn (unknown [172.16.0.50])
	by app1 (Coremail) with UTF8SMTP id IAEQrMCWfUdC0ihrWmczAA--.6056S2;
	Mon, 21 Dec 2026 15:16:18 +0800 (CST)
Received: from [100.95.22.57] (unknown [10.12.191.55])
	by gateway (Coremail) with SMTP id _____wDXfFRA0ihraMEUAA--.997S2;
	Mon, 21 Dec 2026 15:16:17 +0800 (CST)
Message-ID: <1ab7e0e7-0584-4057-8662-fad4caafff01@hust.edu.cn>
Date: Mon, 21 Dec 2026 15:16:16 +0800
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/4] docs/zh_CN: add eCryptfs encrypted keys translation
To: Yi Dongquan <1050663363@qq.com>, linux-doc@vger.kernel.org
Cc: Yi Dongquan <2206114165@stu.xjtu.edu.cn>,
 Chao Liu <chao.liu@processmission.com>, Alex Shi <alexs@kernel.org>,
 Yanteng Si <si.yanteng@linux.dev>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, linux-kernel@vger.kernel.org
References: <tencent_152B6AD0BA874997C201B85F61F6E1C4350A@qq.com>
From: Dongliang Mu <dzm91@hust.edu.cn>
In-Reply-To: <tencent_152B6AD0BA874997C201B85F61F6E1C4350A@qq.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:IAEQrMCWfUdC0ihrWmczAA--.6056S2
Authentication-Results: app1; spf=neutral smtp.mail=dzm91@hust.edu.cn;
X-Coremail-Antispam: 1UD129KBjvJXoW3Wr1fWF4rCrWDuw4xuw1rZwb_yoW7KrWUpa
	sxKFWfKwsYvry2k39xCF1xGF18AF4S93WxGw40qw1jgr95JFWvyryay3yDGFyfuF15Aa4U
	Zr40qrySkanF93DanT9S1TB71UUUUb7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUQGb7Iv0xC_Cr1lb4IE77IF4wAFc2x0x2IEx4CE42xK8VAvwI8I
	cIk0rVWrJVCq3wA2ocxC64kIII0Yj41l84x0c7CEw4AK67xGY2AK021l84ACjcxK6xIIjx
	v20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK
	6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2jsIEc7CjxVAFwI0_GcCE3s1ln4kS14v26r
	1q6r43M2vYz4IE04k24VAvwVAKI4IrM2AIxVAIcxkEcVAq07x20xvEncxIr21l57IF6xkI
	12xvs2x26I8E6xACxx1l5I8CrVACY4xI64kE6c02F40Ex7xfMcIj64x0Y40En7xvr7AKxV
	WxJVW8Jr1lYx0E74AGY7Cv6cx26r4fZr1UJr1lYx0Ec7CjxVAajcxG14v26F4j6r4UJwAm
	72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IY64vIr41lc7CjxVAaw2AFwI0_Jw0_GFylc2xSY4
	AK6svPMxAIw28IcxkI7VAKI48JMxAIw28IcVCjz48v1sIEY20_GFW3Jr1UJwCFx2IqxVCF
	s4IE7xkEbVWUJVW8JwCFI7km07C267AKxVWUAVWUtwC20s026c02F40E14v26r1j6r18MI
	8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_Jw0_GFylIxkGc2Ij64vIr41l
	IxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIx
	AIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2
	jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVjvjDU0xZFpf9x07jeNtxUUUUU=
X-CM-SenderInfo: asqsiiirqrkko6kx23oohg3hdfq/


On 12/21/26 3:05 PM, Yi Dongquan wrote:
> From: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
>
> Translate Documentation/security/keys/ecryptfs.rst into Chinese.
> Add it to the security keys index.
>
> Update the translation through commit ff348763775e
> ("doc: Fix acronym "FEKEK" in ecryptfs").


Hi Dongquan,

You miss the cover letter of your patchset. Resend the patchset with the 
cover letter.

Dongliang Mu


>
> OpenAI Codex was used to prepare an initial translation draft.
> The submitter reviewed and revised it and verified the HTML build.
>
> Co-developed-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Chao Liu <chao.liu@processmission.com>
> Signed-off-by: Yi Dongquan <2206114165@stu.xjtu.edu.cn>
> ---
>   .../zh_CN/security/keys/ecryptfs.rst          | 76 +++++++++++++++++++
>   .../zh_CN/security/keys/index.rst             |  2 +-
>   2 files changed, 77 insertions(+), 1 deletion(-)
>   create mode 100644 Documentation/translations/zh_CN/security/keys/ecryptfs.rst
>
> diff --git a/Documentation/translations/zh_CN/security/keys/ecryptfs.rst b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
> new file mode 100644
> index 000000000000..e3caae7a2822
> --- /dev/null
> +++ b/Documentation/translations/zh_CN/security/keys/ecryptfs.rst
> @@ -0,0 +1,76 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +.. include:: ../../disclaimer-zh_CN.rst
> +
> +:Original: Documentation/security/keys/ecryptfs.rst
> +
> +===========================
> +eCryptfs 文件系统的加密密钥
> +===========================
> +
> +eCryptfs 是一种堆栈式（stacked）文件系统，它使用随机生成的文件
> +加密密钥（File Encryption Key，FEK）透明地加密和解密每个文件。
> +
> +每个 FEK 随后还会由另一个密钥加密。这个用于加密 FEK 的密钥称为
> +FEKEK（File Encryption Key Encryption Key，即用于加密文件加密
> +密钥的密钥）。该操作既可以在内核空间中完成，也可以在用户空间中
> +由名为 ``ecryptfsd`` 的守护进程完成。在前一种情况下，内核
> +CryptoAPI 直接使用 FEKEK 加密 FEK；该 FEKEK 根据用户按提示输入的
> +口令派生得到。在后一种情况下，``ecryptfsd`` 借助外部库加密 FEK，
> +以支持公钥密码学、PKCS#11 和基于 TPM 的操作等其他机制。
> +
> +eCryptfs 定义了一种名为认证令牌（authentication token）的数据
> +结构，用于保存解密 FEK 所需的信息。目前，认证令牌可以存储在
> +``user`` 类型的内核密钥中。``ecryptfs-utils`` 软件包提供的用户
> +空间工具 ``mount.ecryptfs`` 会将该密钥添加到用户的会话密钥环中。
> +
> +随着新格式 ``ecryptfs`` 的引入，``encrypted`` 密钥类型得到了扩展，
> +以便与 eCryptfs 文件系统配合使用。采用这种新格式时，加密密钥中会
> +保存一个认证令牌。该令牌包含一个由内核随机生成、并受上级主密钥
> +保护的 FEKEK。
> +
> +为防范已知明文攻击，通过 ``keyctl print`` 或 ``keyctl pipe`` 命令
> +获取的数据块不会包含完整的认证令牌。由于认证令牌的内容是已知的，
> +该数据块只包含加密后的 FEKEK。
> +
> +使用加密密钥能为 eCryptfs 文件系统带来以下好处：管理员可以安全地
> +生成挂载所需的密钥；在系统启动时，待 ``trusted`` 密钥解封后，再向
> +eCryptfs 提供该挂载密钥，从而确保挂载操作在受控环境中进行。另一个
> +优点是，密钥只在内核层以明文形式存在，因此不会暴露于恶意软件的
> +威胁之下。
> +
> +用法::
> +
> +   keyctl add encrypted name "new ecryptfs key-type:master-key-name keylen" ring
> +   keyctl add encrypted name "load hex_blob" ring
> +   keyctl update keyid "update key-type:master-key-name"
> +
> +其中::
> +
> +	name:= '<16 hexadecimal characters>'
> +	key-type:= 'trusted' | 'user'
> +	keylen:= 64
> +
> +``name`` 由 16 个十六进制字符组成；``key-type`` 可以是 ``trusted``
> +或 ``user``；``keylen`` 固定为 64。
> +
> +在 eCryptfs 文件系统中使用加密密钥的示例：
> +
> +创建一个名为 ``1000100010001000``、长度为 64 字节、格式为
> +``ecryptfs`` 的加密密钥，并使用先前加载的用户密钥 ``test`` 保存它::
> +
> +    $ keyctl add encrypted 1000100010001000 "new ecryptfs user:test 64" @u
> +    19184530
> +
> +    $ keyctl print 19184530
> +    ecryptfs user:test 64 490045d4bfe48c99f0d465fbbbb79e7500da954178e2de0697
> +    dd85091f5450a0511219e9f7cd70dcd498038181466f78ac8d4c19504fcc72402bfc41c2
> +    f253a41b7507ccaa4b2b03fff19a69d1cc0b16e71746473f023a95488b6edfd86f7fdd40
> +    9d292e4bacded1258880122dd553a661
> +
> +    $ keyctl pipe 19184530 > ecryptfs.blob
> +
> +使用已创建的加密密钥 ``1000100010001000``，将一个 eCryptfs 文件系统
> +挂载到 ``/secret`` 目录::
> +
> +    $ mount -i -t ecryptfs -oecryptfs_sig=1000100010001000,\
> +      ecryptfs_cipher=aes,ecryptfs_key_bytes=32 /secret /secret
> diff --git a/Documentation/translations/zh_CN/security/keys/index.rst b/Documentation/translations/zh_CN/security/keys/index.rst
> index 7c28d003fb0a..6c6bd3517b34 100644
> --- a/Documentation/translations/zh_CN/security/keys/index.rst
> +++ b/Documentation/translations/zh_CN/security/keys/index.rst
> @@ -14,9 +14,9 @@
>   .. toctree::
>      :maxdepth: 1
>   
> +   ecryptfs
>   
>   TODOLIST:
>   * core
> -* ecryptfs
>   * request-key
>   * trusted-encrypted

