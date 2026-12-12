Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045209;
	b=E1cadTT8Zti9zdu/yNKxx1COxxWOPQHAkJsQvBCe/jVLhpEE0wC0kZPk8MoOBSTX6lSv
	 3mwm1TGqU3LlOOpBQ5oTkyVw4KEhPHJCv/bhz4NO+j254UDXQdx5q3dc1IOCvhQv4Pwkj
	 V59RTm1HrdfO0zdrfQ/moQxhWNCWdC8honhx0KS5CLuTdIV8mFqAMXB5fj5HGbZnxBH26
	 zOU6XWs3HsP23txjs2xi/rcmMYkyF/U6tZ++4gez+Q6a+Jce3inVQNCgNlzbT5GHklI+Q
	 TTwioumB+PaXY/cy7f5lHllBY+c4Vr+qSJXBd+U7IEWGQhFyOQ63V6rj+xK2U3KeKFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045209;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=3nO4hVEp2VmNY7pa93lYwga8XF3htffpugig5H7DZYA=;
	b=erhAyXBEK39DgOwDxqCyFM3xCQQhEqNl3RAHCkt4gdsP+7aq0LZdhC+8TCOkZZxdUppy
	 UvwFpzn042H+LH2787mLAI1JK6vLyCtLHVdjG9TMnqFPcvUa4lF64nxMwbwZnY+bEoC9P
	 cJZMIwxPlcTWp8EwPh9WIQZl1/QVLHCzS53iIu8w82kopgg6DZOdmRp/EZquKy++9JcZG
	 fhnFezzCtLMCta3DV4kp9UjMUodl7CLMkD7it+ZiDfiQ7jsmUdGjveN7z4XGPBL9sVMak
	 aXZhQT4J0RwFZUSZk1T0dPxTPkjibWbxjsThS62qxL9xMkGSNv4L1J7h98eGq9BdOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6hzUtan;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 766FD606A695;
	Sat, 12 Dec 2026 03:13:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E6hzUtan
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8DD0C1F01571;
	Sat, 12 Dec 2026 03:13:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797045209;
	bh=3nO4hVEp2VmNY7pa93lYwga8XF3htffpugig5H7DZYA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=E6hzUtan/nKd5KiNuc7hfjTaMhkB6EJeiTTeo5NtQ1J9JUHIwNDpUF6Y0Dx9FxKKX
	 rg6oNBntk7gCJ42TrRaUlW2BTKz9Rt22PGWrr0hy+BmvaJP/BmA/j3MVMG8F/Mtqfq
	 ZWduJVWlok5GzKUqq0pSSq1Cy6lAamME+HV+xJSVz3lXa7tdAwvQyFcutN3F7o1V47
	 Fn5BuaQa4sczGHGcPu88YhPwMYH7i5bcEmQvXDS937ykHEBgLOUmV4RrePPdoCwgJw
	 ThaC1HqGsPWonSlD84+znw3V8WaO0+lBW2dlzywfCOfW8Jn8ny05FEGlv0m+UbOOX6
	 iKZrf9YCsT+Fg==
From: "Drew Fustini (Tenstorrent)" <fustini@kernel.org>
Date: Fri, 11 Dec 2026 19:13:18 -0800
Subject: [PATCH v14 3/5] riscv_cbqri: Make RESCTRL_FS available on RISC-V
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
Message-Id: <20261211-dfustini-atl-sc-cbqri-dt-v14-3-bd3fd85c9eff@kernel.org>
References: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
In-Reply-To: <20261211-dfustini-atl-sc-cbqri-dt-v14-0-bd3fd85c9eff@kernel.org>
To: Adrien Ricciardi <aricciardi@baylibre.com>, 
 Alexandre Ghiti <alex@ghiti.fr>, Albert Ou <aou@eecs.berkeley.edu>, 
 Atish Patra <atish.patra@linux.dev>, Babu Moger <babu.moger@amd.com>, 
 Ben Horgan <ben.horgan@arm.com>, Borislav Petkov <bp@alien8.de>, 
 Chen Pei <cp0613@linux.alibaba.com>, 
 Conor Dooley <conor.dooley@microchip.com>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Dave Martin <Dave.Martin@arm.com>, Fenghua Yu <fenghuay@nvidia.com>, 
 Gong Shuai <gong.shuai@sanechips.com.cn>, Gong Shuai <gsh517@gmail.com>, 
 guo.wenjia23@zte.com.cn, James Morse <james.morse@arm.com>, 
 =?utf-8?q?Kornel_Dul=C4=99ba?= <mindal@semihalf.com>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, liu.qingtao2@zte.com.cn, 
 Liu Zhiwei <zhiwei_liu@linux.alibaba.com>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
 Peter Newman <peternewman@google.com>, 
 =?utf-8?q?Radim_Kr=C4=8Dm=C3=A1=C5=99?= <radim.krcmar@oss.qualcomm.com>, 
 Reinette Chatre <reinette.chatre@intel.com>, Rob Herring <robh@kernel.org>, 
 Samuel Holland <samuel.holland@sifive.com>, 
 Sunil V L <sunilvl@oss.qualcomm.com>, Tony Luck <tony.luck@intel.com>, 
 Weiwei Li <liwei1518@gmail.com>, yunhui cui <cuiyunhui@bytedance.com>, 
 Zhanpeng Zhang <zhangzhanpeng.jasper@bytedance.com>, 
 Drew Fustini <fustini@kernel.org>, Conor Dooley <conor@kernel.org>
Cc: Catalin Marinas <catalin.marinas@arm.com>, 
 Jonathan Cameron <jic23@kernel.org>, 
 Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>, 
 Zeng Heng <zengheng@picoheart.com>, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, x86@kernel.org, devicetree@vger.kernel.org, 
 linux-doc@vger.kernel.org
X-Mailer: b4 0.16.1-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1403; i=fustini@kernel.org;
 h=from:subject:message-id; bh=tQUCopDsRbm9LEWqNesBCj/lz/AhP8QkykRZuZxeL9g=;
 b=owGbwMvMwCV2+43O4ZsaG3kYT6slMWTL7L62doJTOIOYvvex2EV7TIOuOexOkq5k+vd7h2dZs
 ukZiYr6jlIWBjEuBlkxRZZNH/IuLPEK/bpg/ottMHNYmUCGMHBxCsBE4i0YGearCFupSKwJ73p9
 wb5cbe7vFftutnWd5ivleKvl/+5jwk9Ghnlly39uiFvlpyEte+LEP8E6wzi9JzJ/ZP5KMkV2zJ3
 uywYA
X-Developer-Key: i=fustini@kernel.org; a=openpgp;
 fpr=1B6F948213EA489734F3997035D5CD577C1E6010

Enough CBQRI support is now present to enable ARCH_HAS_CPU_RESCTRL.
Have RISCV_CBQRI select it so that RESCTRL_FS can be enabled on
RISC-V, and default RISCV_CBQRI to y. RISCV_ISA_SSQOSID is default n,
so this only affects kernels where the user has already opted into
Ssqosid, and on those the CBQRI support is what makes the extension
useful.

This is a separate patch so that no commit makes RESCTRL_FS selectable
before the resctrl glue it depends on exists. Enabling the resctrl
filesystem itself stays a user choice under MISC_FILESYSTEMS.

Tested-by: Chen Pei <cp0613@linux.alibaba.com>
Tested-by: Zeng Heng <zengheng@picoheart.com>
Reviewed-by: Zeng Heng <zengheng@picoheart.com>
Reviewed-by: Sunil V L <sunilvl@oss.qualcomm.com>
Signed-off-by: Drew Fustini (Tenstorrent) <fustini@kernel.org>
---
 drivers/resctrl/Kconfig | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/resctrl/Kconfig b/drivers/resctrl/Kconfig
index 0d7ca2dec308..ed2e4bedb21b 100644
--- a/drivers/resctrl/Kconfig
+++ b/drivers/resctrl/Kconfig
@@ -35,6 +35,8 @@ config ARM64_MPAM_RESCTRL_FS
 menuconfig RISCV_CBQRI
 	bool "RISC-V CBQRI support"
 	depends on RISCV && RISCV_ISA_SSQOSID
+	select ARCH_HAS_CPU_RESCTRL
+	default y
 	help
 	  Capacity and Bandwidth QoS Register Interface (CBQRI) support for
 	  RISC-V cache QoS resources. CBQRI exposes cache capacity

-- 
2.43.0

