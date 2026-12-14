Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797259198;
	b=fG8qVSKrxxMWxlcQ5uzcOEShNGRhwhJi9yxInhVT2T8ne3zWbH/1jtouvBV0z2OqF5w7
	 vOV76L2OR0lzECVUulZUNXQxRJh2tNiacQ0q/fnYIGA/wbbv58WE4YQzSzkXuefVA/zOR
	 qdme3WLJCxTUKMAwoYiWwC8GAY1plEgePn9BS0YJn8ai50oofispNw+CbrC01WvH+7pnR
	 50Gloshnmh5B9msVoke6I6sxUhlRy8/aPNn/HZDjPF7iHxfNCIzywo4qAkLAfK7uo6rlW
	 VBht4bW/HxJDUi8gotL6S2TQUR52FAJw/gFqM3pUuPW9bMsq6n4b8HvzGxGsmAPvM0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797259198;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=rrrAhO41tSSuqIWmGjunZoskTnA9mSseicPnWGXIZXo=;
	b=nnIa71Vm4OlRlNb89lGlNIOYyNmmW3GqcGWRYXacEWTKrB5xdJzqNJN9i2b5f5rg11rZ
	 2as5/KJUC6dcEAbIezBPEGOhscf8kQeBcyzJ26u4NiVBNJDWfGHNmsAajn1XtScr9fya0
	 1fIKFTRFFl/nKhJolsc6RhLec9qF7DufAzghz1poTvUb3Csylyht/LreWKE16hlxipki/
	 AFpHIb1M1grZ+NQEnAen5YFxxKPKhWMi/1j54+pCGH04TccdeD2rP/CuHFuhjTz9PQ6C6
	 H68v07IjAUUmeJJa4eO+uUPnQKWVxxkYgEMzswdFh8b2By85lfigeoup27Mdhpyec5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIIY9kWJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2F5AB606A682
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:39:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OIIY9kWJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDEC1F00936
	for <linux-kernel@vger.kernel.org>; Mon, 14 Dec 2026 14:39:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797259197;
	bh=rrrAhO41tSSuqIWmGjunZoskTnA9mSseicPnWGXIZXo=;
	h=Date:From:To:Cc:Subject;
	b=OIIY9kWJwf0f3hIaaN77zyE26/WnRWYm0vN6wYhlM9SfYHa4of+/7IyvqwpZb3zEu
	 lRwRnRciwQWkm77oPzV9dm0/2oHYjcpshR/hIZxYNU3NKR2mANrWEUmbhslE+0AOIV
	 AkLNG5PZxBlC+CMg9mEynSqytvhpb7DoQjRev+TceSDAmJKJN58KI37k8FzQVIDtMC
	 e7j1CLWuY/z+fkZ+QDdvbk7UhdEy/jvDteASXeZoazMyj5sV0FIEGjUeyHXrWp9CBZ
	 UOnP/zIIG70/5NeV8gLccXZGQGBRjjhBeAVtPICHYUclW8FS+xuCel1OSj8EgzMQkI
	 S1xyUaRkRZl2Q==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 33A7A780043;
	Mon, 14 Dec 2026 09:39:57 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 09:39:57 -0500
X-ME-Sender: <xms:vf8fa8cQ6xdEbgVaoa2-tIatUGKXwcKa32h1nHvQbv74vsstNux_pw>
    <xme:vf8fa5DCK0XXYp2idX9NSmA4zOb4XhhLIbUqD-skzpxpDk3rjDvMT8MM-jYtTeABo
    xQR0vkskkyJnZGxB0Md5mRw5ivmWUfT8eZ-2nn8BdlDX0E6zUxs8vTJ>
X-ME-Proxy-Cause: dmFkZTFZvIXJ3KyyNSok846C+060OO3ppt08AHlrERI+UU3V8a3epc7akGOPqRw7Nn22rp
    uYP82ichSXRwGjBfaHi5dekBBSYPjiyHzqcktHKx9YeN+2md4wpro3K+ffH0pLN0GbIHX3
    SWfxOJohEzEkn00pK4L61EDhlEVA5CBvcs0YtUwGemV03acr25kGKmBq+UvV7+v9iJ5eCf
    I301TI+1+HEd1gGr6U6Qe3RB1xq9zmrGAzm7ERI621IbKD5F8rupLYMvc+BpkRVZmFOz7K
    GcVY5Ie69upvqpb5uXlpV65SGVnSFm1+/a+x3cyqieWkjPcsarCHSy8tRTFW84AsbDFWeF
    ZLinWsSxsGSCy0OHove8aGHXV34bG933c4fIPYHTUvtLJ+e+Qn4CpljICGFA9qljj65gy7
    uN9lTtaE4gTaB/1WnkANnz15dx7p98iFXcdbgTDeq/S7Nb/V4+VkMi3rMCnLkCpWMU35zX
    zrNsuESDRu6+fc5+GA+4Mm0Oyp+zCj2mOH/QDhIYd7ocjr26l7hhijkQG8qSmLvpGDExY4
    jb0zZBD9aVa3v19vTr95fKxmsE6oGuNBbDC9ipqI6ZS2Yb5zLjaM5+Z9VzTTfEfmEnMc3n
    A4arsCzkOpq+iYXk6DpVafEVDt+6OUNeKzj04kLsAG/NeaQMJfEomOgWIzqA
X-ME-Proxy: <xmx:vf8fa1-XjP2bKktKCaVPUCA__pULDmhp_PPvvozHckm0wiCUjoMZ3A>
    <xmx:vf8fa0rsn8HEQ2BbMupniQnGu6gFChcpGeiydED70P8po2V3KWPsZQ>
    <xmx:vf8fayCOoi2rq831NmgGBOqMQs-oDZqTDTfWU3qVU6IGMKiLC1MxNA>
    <xmx:vf8fa-xHNT4hiAaGiaSHPTjI2EXelSUi7ajdxiBarkic6cQxamP-xA>
    <xmx:vf8fa32DITyrYgpHSSw71kiq1yvgCnag1-S5dc7Eufm-Xy73HulIhxiC>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 0412CF6008B; Mon, 14 Dec 2026 09:39:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-kernel@vger.kernel.org
List-Id: <linux-kernel.vger.kernel.org>
List-Post: <mailto:linux-kernel@vger.kernel.org>
List-Help: <mailto:linux-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Aytx1UT6xpDJ
Date: Mon, 14 Dec 2026 09:39:36 -0500
From: "Chris Mason" <mason@kernel.org>
To: danielt@kernel.org, jason.wessel@windriver.com,
 kgdb-bugreport@lists.sourceforge.net
Cc: dianders@chromium.org, riel@surriel.com, linux-kernel@vger.kernel.org
Message-Id: <20261210034644.14865-1-mason@kernel.org>
Subject: [PATCH] kdb: don't read the parent of a reaped task
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

kdb's ps and bt commands cause a use-after-free if a CPU is still
running a task that has been reaped.

A task that nobody waits for reaps itself in exit_notify(), and runs on
for a while. If its parent exits during that time, the task doesn't get
a new one. kdb_ps1() then reads the PID of a freed parent.

The fix used here is to skip the parent of a task that has been reaped.
This also adds a missing rcu_dereference().

Fixes: 5d5314d6795f ("kdb: core for kgdb back end (1 of 2)")
Reviewed-by: Rik van Riel <riel@surriel.com>
Reviewed-by: Douglas Anderson <dianders@chromium.org>
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc6.

It's from this series, and Alexei only took the bpf patches:
https://lore.kernel.org/all/20261208195337.14861-1-mason@kernel.org/

 kernel/debug/kdb/kdb_main.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/debug/kdb/kdb_main.c b/kernel/debug/kdb/kdb_main.c
index 40c332d2179d8..9cffe1837dd67 100644
--- a/kernel/debug/kdb/kdb_main.c
+++ b/kernel/debug/kdb/kdb_main.c
@@ -2197,7 +2197,8 @@ void kdb_ps1(const struct task_struct *p)
 
 	cpu = kdb_process_cpu(p);
 	kdb_printf("0x%px %8d %8d  %d %4d   %c  0x%px %c%s\n",
-		   (void *)p, p->pid, p->parent->pid,
+		   (void *)p, p->pid,
+		   pid_alive(p) ? rcu_dereference(p->parent)->pid : 0,
 		   kdb_task_has_cpu(p), kdb_process_cpu(p),
 		   kdb_task_state_char(p),
 		   (void *)(&p->thread),

base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
