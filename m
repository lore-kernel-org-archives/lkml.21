Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797777816;
	b=LDqWnbl0kIHXoR8OztgFfxgpmYLlCIfLXd66ixgCdAz9zqeZqRTB876BU7+FtcYGjNsy
	 zLgexcAsWy+VgCbW6CVrECR7aB915XQ1bX7UrXR1Q2IZTOrJgrXOmD99yI98XxJP+46Wr
	 I0NcN4/z0bWadSMUYihaq1XwfR7GuWmr5zXChF/ItzE0bzxqdPGIBLewLX93DVNyaOJgJ
	 ZO95fx3MVog1Hrjj+DTw6I5bETnqVaUIa8XUMp6y/HLpS8c2stFMg0GfgvBgmWIZ4cY9H
	 xBPQCAvft4owCVHQu87mECYzWns5PIQTv9T806r2MZtzYf94vffEY7Ezh+sN64Vxh+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797777816;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=T3HAlXundyDTPy/ngWtaHW3mAJ/pzSzumNzaYFD1vEE=;
	b=FSniePRWm59NJGXx7hgGyhWm3dexuC8CK1GNrNIRX+fmVULlBl/icZlZaWsarqblv+f6
	 1/QIVhmPMbadvkZF6I3oENPbM8F+Wcqwp9RtPzKHE77FJYrf5Qf3ZplqCB9WguItDwqBa
	 3vLDbfG7q3LswswOnpjXtb+XQsY0tJcVwnQyxjbTxUm5OrG8aIZ13NlrJBp653TOkY3Y0
	 UHMo7R1lnXtbPLi05rFCQKbYifmw2qA9TEu1uerx6tyBi2+p62wdTge1X9XvWdS5e3Sjp
	 gFiKO8JtcaAHt4agAOO2nI/4twqXoOZxjXtWnGH+ajb/9YMmOwHLYCt+kinhBfCez4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS8TCWQ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53883606A31A;
	Sun, 20 Dec 2026 14:43:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fS8TCWQ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CC381F000D9;
	Sun, 20 Dec 2026 14:43:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797777815;
	bh=T3HAlXundyDTPy/ngWtaHW3mAJ/pzSzumNzaYFD1vEE=;
	h=From:To:Cc:Subject:Date;
	b=fS8TCWQ1/LRtBuYknqX3yyXBQQreUzDmy1MAnlEDjRKpnVPkwidyg7z5rairh7UlG
	 bHhE5G7rWu0aWwSQc6APBOnUeYS0hHZQZ5a6t1W3xPQFzD9FArAQCGbooM/70C7lVn
	 dI/2H9FwIFqCPXVICEz1a79Y7AokBzjvIK2ZOEhXMPHMStG94DXxDUfjUQER7OC/Jw
	 lJX2YjITudMKPzNR4hmzoE+w3NPX4HmfnWBlAlHaz3vwlm8BTmf+QakW4o6bOjaS0Y
	 4PCkDent1DAxQLWcd//w6jwxm0c1D8Ui+IPmTnjBAa8ifoUp6bWf2b+cZR1e1NjIVT
	 GyMX4EcBg5h2w==
From: Sasha Levin <sashal@kernel.org>
To: Alexander Graf <graf@amazon.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Sasha Levin <sashal@kernel.org>,
	The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	David Hildenbrand <david@kernel.org>,
	Shivank Garg <shivankg@amd.com>,
	Mark Brown <broonie@kernel.org>,
	linux-next@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] nitro_enclaves: don't use PROCESS_PAGES_NON_PREEMPT_BATCH
Date: Sun, 20 Dec 2026 09:43:33 -0500
Message-ID: <20261220144333.2625612-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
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

ne_zero_span_pages() caps the zeroing span at
PROCESS_PAGES_NON_PREEMPT_BATCH when the preemption model is not
preemptible. Commit ba9ec212f583 ("mm/memory: drop
PROCESS_PAGES_NON_PREEMPT_BATCH") in the mm tree removes that constant,
so the driver no longer builds once the two trees are merged:

  drivers/virt/nitro_enclaves/ne_misc_dev.c:4500:22: error: 'PROCESS_PAGES_NON_PREEMPT_BATCH' undeclared (first use in this function)

Clear a single page per span in that case, as the mm commit does in
clear_contig_highpages(). Since commit 7dadeaa6e851 ("sched: Further
restrict the preemption modes"), x86 and arm64, the only architectures
this driver builds on, only offer preemptible models, so this changes
nothing in practice.

Fixes: 2dba97359cd7 ("nitro_enclaves: Add NE_ALLOC_MEMORY ioctl")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
Build tested on char-misc-next, with and without ba9ec212f583 on top
(x86_64 with gcc, arm64 with clang). I have no Nitro hardware to run it
on. ba9ec212f583 is in David's 7.5 MM pull to Linus, so the merge
window build breaks the same way if char-misc goes in without this.

 drivers/virt/nitro_enclaves/ne_misc_dev.c | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/drivers/virt/nitro_enclaves/ne_misc_dev.c b/drivers/virt/nitro_enclaves/ne_misc_dev.c
index e131502560683..f19bd46ceaffe 100644
--- a/drivers/virt/nitro_enclaves/ne_misc_dev.c
+++ b/drivers/virt/nitro_enclaves/ne_misc_dev.c
@@ -4483,9 +4483,8 @@ static int ne_zero_span(void *arg, struct page *page, u64 off, u64 len)
 
 /*
  * How much of a run one span of the zeroing walk covers. clear_user_highpages()
- * does not reschedule, so under a cooperatively scheduled model a caller has to
- * keep a batch within PROCESS_PAGES_NON_PREEMPT_BATCH, which is a single page on
- * every architecture that does not supply its own clear_pages(). Under
+ * does not reschedule, so under a cooperatively scheduled model clear a single
+ * page per span and let the walk reschedule between spans. Under
  * PREEMPT_DYNAMIC the model comes from the command line, so this asks at run
  * time rather than testing a config symbol. Either way NE_ZERO_SPAN_PAGES stays
  * the upper bound, so a fatal signal is still noticed within a few megabytes of
@@ -4496,8 +4495,7 @@ static unsigned long ne_zero_span_pages(void)
 	if (preempt_model_preemptible())
 		return NE_ZERO_SPAN_PAGES;
 
-	return min_t(unsigned long, NE_ZERO_SPAN_PAGES,
-		     PROCESS_PAGES_NON_PREEMPT_BATCH);
+	return 1;
 }
 
 /**

base-commit: 56eb0eec6fcfae309096f144903b85a7923352bd
-- 
2.53.0

