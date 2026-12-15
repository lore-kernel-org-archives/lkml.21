Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351532;
	b=pldboeuPA7yRv/py737u4T5yvOyKRRqHCA0GjbfJ+byvl/7IhXqKlrLMzTisD2GxGvZx
	 Ps7hQiVOBVSZXwRhJCQq+aCeky595NvB224x1WAQQIdbHr13TlUFNCFi0EYfdBlKrnyVT
	 z5xwKEctWWcP0YipG02bIn+yUjO/YXVrgJFLTD/K8IgQ72aSWKXdx0PLZIcsYvxBvMXVv
	 t+RFp1OAIN0H5cu5FJ8zlCIuG02ric70nPw2kpGiGYoo/3ddGhPh7vK0ExOuVtnLfOPlj
	 13notGUeRzzrwCTOUjYQAZklt72l/trl8Jw4CJKvSMpgHSSSIv533kOPrhYyvlivVAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351532;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=dPGCzN8s8QbOhjvCPkDrlexkZekGAOES4qa7a6P1Vio=;
	b=icsLs3l6DBr5GuV83/yGsXqnaRgq642zq3KCZPXSl4B4PbJgipxJ+LU7501wVIS371XS
	 JlUZlwcevxiPx2IjvmEN9rLcLLQKWVjZS6dp3rOssic+LA0+jbkFpTeQCwe46OpOkic/+
	 eUNCb60QH37a7OZ1+uPENcb4QWYvQo5aRd6eqXl8fpbp7v13ArfMki8AfozrSMDCp+5zH
	 UU06X7vTGPnmQPGlNOBkxEWp/RPGuhgRI7WkArY+A/cj4q6m94Volqa58K3uuRxXzpE78
	 uzftlWR+iOy5oBWnIkMG7bsLV5eaNwSCgsS0HxiLWqcZqZr1/o+CZUAPJ/tOLcL2qTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UuPLW2Av;
	arc=none smtp.remote-ip=162.62.57.49
Received: from out162-62-57-49.mail.qq.com (out162-62-57-49.mail.qq.com [162.62.57.49])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9979606A31D
	for <linux-kernel@vger.kernel.org>; Tue, 15 Dec 2026 16:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9979606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=UuPLW2Av
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1797351520; bh=dPGCzN8s8QbOhjvCPkDrlexkZekGAOES4qa7a6P1Vio=;
	h=From:To:Cc:Subject:Date;
	b=UuPLW2Avy1CDbe/n+2x7NaLzz+fAKXisRY0gib9WiJkt+S4GoWTz5j9LvFUZaMeNz
	 JJo+vmhXwL7FYsbXKIGOEV1vA07VKontEMFOYPBk4Ez7oWQLbbYrpodABIGXPOZu3j
	 wrT38fzdxDvFymhOKTulfmHcBjZRpJ7Xg7Ibxg5E=
Received: from qq.com ([110.155.200.47])
	by newxmesmtplogicsvrszc56-0.qq.com (NewEsmtp) with SMTP
	id 4A52CE66; Wed, 16 Dec 2026 00:18:37 +0800
X-QQ-mid: xmsmtpt1797351517t7pccp15u
Message-ID: <tencent_17712B47FC3D1D2B355310CC4DB074903806@qq.com>
X-QQ-XMAILINFO: MRMtjO3A6C9XsA6j1KTgELNE7AJTqOiNYmfJsSJ/2fxqqS135R10oquy+PS/CP
	 cYX8+5w4wWL6oOYJJx4OLPOSAYXy2SZxftSq/XNwp16fxe/wPnI+wHqFAJFKYecLYK0XqjM5qgIZ
	 eU8rBL5p33/r7xkMLYxCRBU+s7KIagg4/dbQ0Ui+MVGcFgB2tWaeaac9U90akgZbF/bWu4tm9Lb7
	 eUJ/yXPB4A5p7oFrAzGoyehpbTy/A+ZWU5RvnDvLx+6kuvV9boDyGM10Q3WfvGmmAb474X9zM1wr
	 cn+6gRehozNj22V7kTBnqHLhH3HTz2Cw//Gg1tzXkrcYvyEWwW9V4gQDI9PUTBPDmRV6q6sxV0cB
	 vJGyB1zT2dN7biGXLd0GEYHGafKxsGii1RUm9zMdKtrzB0JVW457K5fmKsdEwW0HVvH+ONZi8Xi2
	 IwpJGgd4mYJyCx+pu0Dp7O5XgqSabzrTT+M9lkmm/wqV1FB85M4GF1pYPHasD0Eq9yz9fIWFtDQW
	 3FzYOWsri8sNbvF6bzhj1gP3AL8nKhrIVS+iLVpXPJMiM74PtfR28e8JvrLzEPHdqJbDJuK8VfFp
	 iFOcA9Tp3DrJ4rhZhYqs3eXBidJTUc2dHe2VdAcVgWGQlWYQZ2AjqVY0pFglm4wCsNCwRnsD5WvO
	 LfJnCjmW6bwR3i0pvj0YNKvYKDEofILKJ8BoOBHGcvWjTGfwrp19i3GSjgvOUxO6DQq+VVizqxNZ
	 2NC8n8AAGHQsz0kcs+Z0ageio5rzzes5RV0hE00MwzxNAImAVzyZQ8S1GQlUJJ1Ueol+Ywtcj4ni
	 0O4W8srESDnK3mKp1oV+c3I/CXuyorT/AmaQiROX0ssXy+hrCdBLuzn73/M/G6km2/ag1o1bOv70
	 W7oUPqiQP0PS/z6SAD2zPPE7BZSMfhGqzU9gvgs2NAC7q+t2jXr7lgY2kM8zSdaenU+Chul+G4xq
	 6r26EWTHz+rnbjWsx4MAOxOk1fivTkSTG/2l+ULlpPpImO+eyxq/41xruhuA5efxMIMUK29kI=
X-QQ-XMRINFO: Mp0Kj//9VHAxzExpfF+O8yhSrljjwrznVg==
From: Dongsheng Liu <2509730023@qq.com>
To: Andrew Morton <akpm@linux-foundation.org>
Cc: Wei Yang <richard.weiyang@gmail.com>,
	Jason Gunthorpe <jgg@nvidia.com>,
	linux-kernel@vger.kernel.org
Subject: [PATCH] lib/interval_tree: skip nodes that cannot extend a used span
Date: Wed, 16 Dec 2026 00:18:38 +0800
X-OQ-MSGID: <20261215161838.1437-1-2509730023@qq.com>
X-Mailer: git-send-email 2.43.0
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

From: Dongsheng Liu <2024015663@st.cupk.edu.cn>

interval_tree_span_iter_next_gap() asks for every node intersecting
the original query, even after a node covers most of it. If a long
interval contains many short ones, the iterator visits them all just
to discard their end points. Overlapping access ranges are allowed
in IOMMUFD, which walks spans when dropping an access.

Look for the next intersection with [cur->last + 1, last_index].
The subtree maximum lets interval_tree_iter_next() skip subtrees
ending inside the span. Its current node only needs to start at or
before last_index, which remains true as the lower bound advances.

Every returned successor ends strictly after cur. If it starts at
or before the first uncovered index, it extends the span. Otherwise
it is the first node after a hole. Stop before adding one when cur
already covers last_index, including when last_index is ULONG_MAX.

For 4096 intervals [i, 8191 - i] and a query of [0, 8192], the last
index is a hole. The old loop makes 4096 successor calls, whereas
the new one makes one. Just stopping at the query end would still
walk every node in this example.

OpenAI Codex identified the optimization, drafted the code and
message, and generated and ran the userspace tests.

Signed-off-by: Dongsheng Liu <2024015663@st.cupk.edu.cn>
---
Based on Linux v7.4-rc4 (b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f).

The request was to find a hardware-independent optimization, compare
interval distributions and examine a kernel caller and code generation.

The userspace harness used the kernel's read-side interval tree code
on prebuilt balanced trees. It checked all interval subsets over five
indices at both ends of the 32-bit and 64-bit domains against a
pointwise oracle, including forward advances. It also exercised the
IOMMUFD double-span iterator on synthetic ranges. No kernel build or
in-kernel performance test was run.

For 4096 intervals with random start increments of 1 to 8 and lengths
of 1 to 12 (90%) or 257 (10%), the median paired query time fell by
66% with GCC 13.2 and 59% with Clang 17. With 4096 disjoint points
at even indices it rose by 4% with GCC and fell by 4% with Clang.
These are eight-round Windows x86-64 host microbenchmarks at -O2,
with 64-bit indices, not measurements of IOMMUFD throughput.

 lib/interval_tree.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/lib/interval_tree.c b/lib/interval_tree.c
index 9ceb084b6b4e..39c24e544511 100644
--- a/lib/interval_tree.c
+++ b/lib/interval_tree.c
@@ -29,21 +29,25 @@ EXPORT_SYMBOL_GPL(interval_tree_iter_next);
  * If there is a tailing hole, nodes[1] is now NULL. A hole span is between
  * nodes[0]->last and last_index.
  *
- * If the contiguous used range span to last_index, nodes[1] is set to NULL.
+ * Once the used span reaches last_index, there is no next node to report.
  */
 static void
 interval_tree_span_iter_next_gap(struct interval_tree_span_iter *state)
 {
 	struct interval_tree_node *cur = state->nodes[1];
+	unsigned long start;
 
-	state->nodes[0] = cur;
 	do {
-		if (cur->last > state->nodes[0]->last)
-			state->nodes[0] = cur;
-		cur = interval_tree_iter_next(cur, state->first_index,
-					      state->last_index);
-	} while (cur && (state->nodes[0]->last >= cur->start ||
-			 state->nodes[0]->last + 1 == cur->start));
+		state->nodes[0] = cur;
+		if (cur->last >= state->last_index) {
+			state->nodes[1] = NULL;
+			return;
+		}
+
+		/* Skip intervals that cannot extend the current span. */
+		start = cur->last + 1;
+		cur = interval_tree_iter_next(cur, start, state->last_index);
+	} while (cur && cur->start <= start);
 	state->nodes[1] = cur;
 }
 

